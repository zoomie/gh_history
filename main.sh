#!/bin/bash

start_date="2008-01-01"
end_date=$(date +%Y-%m-%d)

current_hash=$(echo -n "0" | sha256sum | awk '{print $1}')
echo "$current_hash" > sha256_logs.txt

current=$(date -j -f "%Y-%m-%d" "$start_date" +%s)
end=$(date -j -f "%Y-%m-%d" "$end_date" +%s)

while [ $current -le $end ]; do
  # Get the date in YYYY-MM-DD format for display
  date_str=$(date -r $current +%Y-%m-%d)
  git_date=$(date -r $current +"%a %b %d %H:%M:%S %Y %z")

  # Hash the previous hash
  current_hash=$(echo -n "$current_hash" | sha256sum | awk '{print $1}')
  echo "$current_hash" >> sha256_logs.txt
  git add sha256_logs.txt

  export GIT_AUTHOR_DATE="$git_date"
  export GIT_COMMITTER_DATE="$git_date"
  git commit -m "Daily commit for $date_str"

  current=$((current + 86400))
done

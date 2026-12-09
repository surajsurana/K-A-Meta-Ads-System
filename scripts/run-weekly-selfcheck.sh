#!/usr/bin/env bash
# Weekly pipeline self-check — invoked by cron on the droplet. See docs/proactive-operations.md.
JOB_NAME="weekly-selfcheck"
PROMPT_FILE="prompts/weekly-system-selfcheck.md"
# Shares the run lock with every scheduled job (they all hard-sync the same
# working directory). Cron fires this every Wednesday at 6:30 IST, only 10
# minutes after monthly-strategic-review's 6:20 IST slot on the 2nd of the
# month, so whenever the 2nd falls on a Wednesday the two jobs collide; wait
# behind a running monthly review (up to its 70-min cap) rather than failing
# after the default 5 minutes, same as lead-quality-sos and monthly-review's
# own fix for the equivalent Monday/Thursday collision with weekly-review.
export KA_LOCK_WAIT_S=4500
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/_run-common.sh"
ka_run_headless

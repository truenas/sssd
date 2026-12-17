#!/usr/bin/env bash

######################################################################
# Map a git ref (branch name) to the TrueNAS train whose rolling
# <train>-nightly kernel, OpenZFS and Samba deb releases this SSSD is built
# against.
#
#   train-for-ref.sh REF
#
# REF - branch name, e.g. truenas/2.9-ltm, or a pull
#       request base ref.
#
# Prints REF's train from .github/trains.json, or default_train if REF
# is not listed.
######################################################################

set -eu

resolve="$(dirname "$0")/resolve-train.py"
rc=0
entry=$("$resolve" branch "${1:-}") || rc=$?
case $rc in
  0) ;;
  3) entry=$("$resolve" default) ;;  # not listed
  *) exit "$rc" ;;                   # invalid config
esac
jq -r '.train' <<< "$entry"

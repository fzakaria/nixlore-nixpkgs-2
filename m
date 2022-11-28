From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] maintainers/scripts: Use Bash shebang line for files with bashisms
Date: Mon, 28 Nov 2022 21:49:35 +0000
Message-ID: <203517.patch.c6f7d060481c@nixpkgs.nixlore.dev>
In-Reply-To: <203517@nixpkgs.nixlore.dev>
References: <203517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203517/commits/c6f7d060481c638576731469bf8762f60a9fc913
X-GitHub-Login: gefla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/debian-patches.sh          | 2 +-
 maintainers/scripts/eval-release.sh            | 2 +-
 maintainers/scripts/update-channel-branches.sh | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/maintainers/scripts/debian-patches.sh b/maintainers/scripts/debian-patches.sh
index de6be136ca77..1f021c224c3a 100755
--- a/maintainers/scripts/debian-patches.sh
+++ b/maintainers/scripts/debian-patches.sh
@@ -1,4 +1,4 @@
-#!/bin/sh
+#!/usr/bin/env bash
 
 # Download patches from debian project
 # Usage $0 debian-patches.txt debian-patches.nix
diff --git a/maintainers/scripts/eval-release.sh b/maintainers/scripts/eval-release.sh
index e0dfaf1de74c..b588c767b6ae 100755
--- a/maintainers/scripts/eval-release.sh
+++ b/maintainers/scripts/eval-release.sh
@@ -1,4 +1,4 @@
-#! /bin/sh
+#!/usr/bin/env bash
 
 if [[ -z "$VERBOSE" ]]; then
   echo "You may set VERBOSE=1 to see debug output or to any other non-empty string to make this script completely silent"
diff --git a/maintainers/scripts/update-channel-branches.sh b/maintainers/scripts/update-channel-branches.sh
index d65cf3ec5f63..eaa731adccce 100755
--- a/maintainers/scripts/update-channel-branches.sh
+++ b/maintainers/scripts/update-channel-branches.sh
@@ -1,4 +1,4 @@
-#!/bin/sh
+#!/usr/bin/env bash
 set -e
 
 : ${NIXOS_CHANNELS:=https://nixos.org/channels/}

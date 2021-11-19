From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] androidenv: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:48 +0000
Message-ID: <146601.patch.cace76044cc2@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/cace76044cc2c58c07213f1989a7346aea12ff55
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/development/mobile/androidenv/fetchrepo.sh     | 1 +
 pkgs/development/mobile/androidenv/querypackages.sh | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/mobile/androidenv/fetchrepo.sh b/pkgs/development/mobile/androidenv/fetchrepo.sh
index 61f8aa66fe7c..0e3f195dea0f 100755
--- a/pkgs/development/mobile/androidenv/fetchrepo.sh
+++ b/pkgs/development/mobile/androidenv/fetchrepo.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p curl
+# shellcheck shell=bash
 
 die() {
     echo "$1" >&2
diff --git a/pkgs/development/mobile/androidenv/querypackages.sh b/pkgs/development/mobile/androidenv/querypackages.sh
index 4abf4f936405..16e7a1d5ab88 100755
--- a/pkgs/development/mobile/androidenv/querypackages.sh
+++ b/pkgs/development/mobile/androidenv/querypackages.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p jq
+# shellcheck shell=bash
 
 set -e
 

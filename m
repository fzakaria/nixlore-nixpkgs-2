From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] jicofo: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:06 +0000
Message-ID: <146601.patch.5ffcbc46348f@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/5ffcbc46348f2e8b2bf7c2e0b59e5d4cf25941e2
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/ji/jicofo/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ji/jicofo/update.sh b/pkgs/by-name/ji/jicofo/update.sh
index 1b72920ac33b..63079c8f9045 100755
--- a/pkgs/by-name/ji/jicofo/update.sh
+++ b/pkgs/by-name/ji/jicofo/update.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p curl pup common-updater-scripts
+# shellcheck shell=bash
 
 set -eu -o pipefail
 

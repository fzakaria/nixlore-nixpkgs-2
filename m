From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] mkgmap: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:16 +0000
Message-ID: <146601.patch.7cf7a004d95f@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/7cf7a004d95f5dc33061556b76fec661afcce7b2
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/mk/mkgmap-splitter/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mk/mkgmap-splitter/update.sh b/pkgs/by-name/mk/mkgmap-splitter/update.sh
index ddfca9359359..cce40a011978 100755
--- a/pkgs/by-name/mk/mkgmap-splitter/update.sh
+++ b/pkgs/by-name/mk/mkgmap-splitter/update.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p curl common-updater-scripts
+# shellcheck shell=bash
 
 set -euo pipefail
 

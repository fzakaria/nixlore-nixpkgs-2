From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] jibri: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:15 +0000
Message-ID: <146601.patch.c62d35ba2933@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/c62d35ba2933277717e3cf90398e8096c3ea6771
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/ji/jibri/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ji/jibri/update.sh b/pkgs/by-name/ji/jibri/update.sh
index 60e348ff0e20..e74caf119483 100755
--- a/pkgs/by-name/ji/jibri/update.sh
+++ b/pkgs/by-name/ji/jibri/update.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p curl pup common-updater-scripts
+# shellcheck shell=bash
 
 set -eu -o pipefail
 

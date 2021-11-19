From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] netpbm: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:13 +0000
Message-ID: <146601.patch.44bb02bac83c@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/44bb02bac83c2a18045f43a1be8009f1ea08fcf5
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/ne/netpbm/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/netpbm/update.sh b/pkgs/by-name/ne/netpbm/update.sh
index 670e872e951d..d3f7d2d9169a 100755
--- a/pkgs/by-name/ne/netpbm/update.sh
+++ b/pkgs/by-name/ne/netpbm/update.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -p bash -p subversion -p common-updater-scripts -i bash
+# shellcheck shell=bash
 
 die() {
     echo "error: $1" >&2

From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] purescript: add missing dependency to update script
Date: Thu, 26 Aug 2021 01:25:44 +0000
Message-ID: <135729.patch.688eef3c0442@nixpkgs.nixlore.dev>
In-Reply-To: <135729@nixpkgs.nixlore.dev>
References: <135729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135729/commits/688eef3c0442bc023a94ba5cc3bc5b610ae56a82
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/compilers/purescript/purescript/update.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/purescript/purescript/update.sh b/pkgs/development/compilers/purescript/purescript/update.sh
index de8787ba4cca..ea6663d810c4 100755
--- a/pkgs/development/compilers/purescript/purescript/update.sh
+++ b/pkgs/development/compilers/purescript/purescript/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq -I nixpkgs=.
+#!nix-shell -i bash -p curl gnused jq -I nixpkgs=.
 #
 # This script will update the purescript derivation to the latest version.
 

From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] purescript: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:45 +0000
Message-ID: <146601.patch.a8f8ea40a4b0@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/a8f8ea40a4b0180e443f9daaeb60dcc7bb1a3466
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/development/compilers/purescript/purescript/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/purescript/purescript/update.sh b/pkgs/development/compilers/purescript/purescript/update.sh
index 0834fbf5d1dc..4d731812164a 100755
--- a/pkgs/development/compilers/purescript/purescript/update.sh
+++ b/pkgs/development/compilers/purescript/purescript/update.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p curl gnused jq -I nixpkgs=.
+# shellcheck shell=bash
 #
 # This script will update the purescript derivation to the latest version.
 

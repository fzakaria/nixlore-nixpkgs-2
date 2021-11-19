From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] purescript: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:53 +0000
Message-ID: <146601.patch.0d928c27d176@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/0d928c27d176352ccb3da87f83678ecb0f49e45f
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/sp/spago-legacy/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sp/spago-legacy/update.sh b/pkgs/by-name/sp/spago-legacy/update.sh
index 5ac99bdb0be0..0068e468dea2 100755
--- a/pkgs/by-name/sp/spago-legacy/update.sh
+++ b/pkgs/by-name/sp/spago-legacy/update.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p curl jq haskellPackages.cabal2nix-unstable.bin nix-prefetch-scripts -I nixpkgs=.
+# shellcheck shell=bash
 #
 # This script will update the spago-legacy derivation to the latest version using
 # cabal2nix.

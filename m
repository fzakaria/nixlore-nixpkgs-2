From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] dconf2nix: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:51 +0000
Message-ID: <146601.patch.a9a23b510e0c@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/a9a23b510e0c61b41f1cbda21a05494f7bead424
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/development/tools/haskell/dconf2nix/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/haskell/dconf2nix/update.sh b/pkgs/development/tools/haskell/dconf2nix/update.sh
index 8129824e256b..2a2dd6b148b8 100755
--- a/pkgs/development/tools/haskell/dconf2nix/update.sh
+++ b/pkgs/development/tools/haskell/dconf2nix/update.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p cabal2nix curl jq
+# shellcheck shell=bash
 #
 # This script will update the dconf2nix derivation to the latest version using
 # cabal2nix.

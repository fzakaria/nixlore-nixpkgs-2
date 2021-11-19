From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] elm: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:43 +0000
Message-ID: <146601.patch.8043b2f54f65@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/8043b2f54f656cc833f051c1c16812cb3bf6949c
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/development/compilers/elm/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/elm/update.sh b/pkgs/development/compilers/elm/update.sh
index 661ff47c8068..cb8dc9a139df 100755
--- a/pkgs/development/compilers/elm/update.sh
+++ b/pkgs/development/compilers/elm/update.sh
@@ -1,6 +1,7 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -I nixpkgs=../../../..
 #!nix-shell --pure -p nix cacert cabal2nix elm2nix nixfmt -i bash ../../../..
+# shellcheck shell=bash
 
 set -o errexit
 set -o nounset

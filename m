From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "haskell.ghc8102Binary: fix extra inputs"
Date: Sat, 26 Sep 2020 12:38:02 +0000
Message-ID: <98859.patch.48f7d5f4497c@nixpkgs.nixlore.dev>
In-Reply-To: <98859@nixpkgs.nixlore.dev>
References: <98859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98859/commits/48f7d5f4497c83667558b4af9ce6d90f43a89486
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit fb719d957f9addd3adf01ec44c0adaf68eb20282.
---
 pkgs/development/compilers/ghc/8.10.2-binary.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/ghc/8.10.2-binary.nix b/pkgs/development/compilers/ghc/8.10.2-binary.nix
index 87d341a10f1f..8dbe6bdae1a0 100644
--- a/pkgs/development/compilers/ghc/8.10.2-binary.nix
+++ b/pkgs/development/compilers/ghc/8.10.2-binary.nix
@@ -2,7 +2,6 @@
 , fetchurl, perl, gcc
 , ncurses6, gmp, glibc, libiconv
 , llvmPackages
-, ...
 }:
 
 # Prebuilt only does native

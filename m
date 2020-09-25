From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.ghc8102Binary: fix extra inputs
Date: Fri, 25 Sep 2020 22:21:02 +0000
Message-ID: <98808.patch.8ed8118afdd9@nixpkgs.nixlore.dev>
In-Reply-To: <98808@nixpkgs.nixlore.dev>
References: <98808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98808/commits/8ed8118afdd98f4a642408a792bb21367c3029e4
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ghc/8.10.2-binary.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/ghc/8.10.2-binary.nix b/pkgs/development/compilers/ghc/8.10.2-binary.nix
index 8dbe6bdae1a0..87d341a10f1f 100644
--- a/pkgs/development/compilers/ghc/8.10.2-binary.nix
+++ b/pkgs/development/compilers/ghc/8.10.2-binary.nix
@@ -2,6 +2,7 @@
 , fetchurl, perl, gcc
 , ncurses6, gmp, glibc, libiconv
 , llvmPackages
+, ...
 }:
 
 # Prebuilt only does native

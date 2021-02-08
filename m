From: =?utf-8?q?Paul_Lie=CC=81tar?= <paul@lietar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Remove trailing whitespace.
Date: Mon, 08 Feb 2021 13:59:05 +0000
Message-ID: <112401.patch.70920fcb4d62@nixpkgs.nixlore.dev>
In-Reply-To: <112401@nixpkgs.nixlore.dev>
References: <112401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112401/commits/70920fcb4d6288024e411b167b2123da1c19bf96
X-GitHub-Login: plietar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a68bd31e0995..a939e5350b5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9676,7 +9676,7 @@ in
   gerbil-support = callPackage ../development/compilers/gerbil/gerbil-support.nix { };
   gerbilPackages-unstable = gerbil-support.gerbilPackages-unstable; # NB: don't recurseIntoAttrs for (unstable!) libraries
 
-  gccFun = callPackage (with stdenv.targetPlatform; 
+  gccFun = callPackage (with stdenv.targetPlatform;
     if (isVc4 || libc == "relibc") then ../development/compilers/gcc/6
     else if isXtensa then ../development/compilers/gcc/8
     else ../development/compilers/gcc/10);

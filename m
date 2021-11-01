From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] edk2: fix syntax
Date: Mon, 01 Nov 2021 16:11:35 +0000
Message-ID: <144137.patch.2e131af5fae3@nixpkgs.nixlore.dev>
In-Reply-To: <144137@nixpkgs.nixlore.dev>
References: <144137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144137/commits/2e131af5fae3985c9f8ed47dd4b9ef65cea0555a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/edk2/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
index a2ae6e544d7c..b92a7b5d1910 100644
--- a/pkgs/development/compilers/edk2/default.nix
+++ b/pkgs/development/compilers/edk2/default.nix
@@ -1,15 +1,14 @@
-{
-  stdenv,
-  clangStdenv,
+{ stdenv
+, clangStdenv
 , fetchFromGitHub
 , fetchpatch
 , libuuid
 , python3
-  bc,
-  clang_9,
-  llvmPackages_9,
-  overrideCC,
-  lib,
+, bc
+, clang_9
+, llvmPackages_9
+, overrideCC
+, lib
 }:
 
 let

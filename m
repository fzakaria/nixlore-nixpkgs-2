From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/development/compilers/edk2/default.nix
Date: Mon, 01 Nov 2021 16:11:33 +0000
Message-ID: <144137.patch.2916691c6139@nixpkgs.nixlore.dev>
In-Reply-To: <144137@nixpkgs.nixlore.dev>
References: <144137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144137/commits/2916691c61396310e10ecda667778c4c2808e720
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/compilers/edk2/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
index 71341ee081bd..99c329200b18 100644
--- a/pkgs/development/compilers/edk2/default.nix
+++ b/pkgs/development/compilers/edk2/default.nix
@@ -1,10 +1,10 @@
 {
   stdenv,
   clangStdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  libuuid,
-  python3,
+, fetchFromGitHub
+, fetchpatch
+, libuuid
+, python3
   bc,
   clang_9,
   llvmPackages_9,

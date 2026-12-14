From: "Tristan Ross" <rosscomputerguy@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] llvmPackages_git: 24.0.0-unstable-2026-11-29 -> 24.0.0-unstable-2026-12-06
Date: Mon, 14 Dec 2026 01:13:42 +0000
Message-ID: <602149.patch.e365d7f6849b@nixpkgs.nixlore.dev>
In-Reply-To: <602149@nixpkgs.nixlore.dev>
References: <602149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602149/commits/e365d7f6849b9ec6c15346976509383ebdcf099e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dc000c2d8d18d2f48bffa65fe6022eb790020629)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 095415072e05..54e1c6faacb8 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -29,9 +29,9 @@ let
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
     "23.1.6".officialRelease.sha256 = "sha256-zhZdCo2xbt9G9wKTsLsjDZcdA+zn+fi9ygd0hkNe3Rc=";
     "24.0.0-git".gitRelease = {
-      rev = "f7fe6f1a86f3ad5e773a22e301b844ac08938c83";
-      rev-version = "24.0.0-unstable-2026-11-29";
-      sha256 = "sha256-wF2fY6PCgLBEQZt4gjGhtvc2X6nQR77TOIPdpgUwDf0=";
+      rev = "50f5877f083e1a37a3a9f584f6b8ddeb769698c6";
+      rev-version = "24.0.0-unstable-2026-12-06";
+      sha256 = "sha256-nFBc0ApEfYWFSjVahuBZns72+cbn5emfhGMp4wO0DOQ=";
     };
   }
   // llvmVersions;

From: "Tristan Ross" <rosscomputerguy@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages_git: 24.0.0-unstable-2026-11-22 -> 24.0.0-unstable-2026-11-29
Date: Mon, 14 Dec 2026 01:13:41 +0000
Message-ID: <602149.patch.7f8c384d2967@nixpkgs.nixlore.dev>
In-Reply-To: <602149@nixpkgs.nixlore.dev>
References: <602149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602149/commits/7f8c384d2967e67754809543d610f3423e06de96
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3236100147eaa353b3f0282c9c22933be55857eb)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 78a4a8899602..095415072e05 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -29,9 +29,9 @@ let
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
     "23.1.6".officialRelease.sha256 = "sha256-zhZdCo2xbt9G9wKTsLsjDZcdA+zn+fi9ygd0hkNe3Rc=";
     "24.0.0-git".gitRelease = {
-      rev = "90d1fabfcc3f99cb5438c260bafdfd5d4214c493";
-      rev-version = "24.0.0-unstable-2026-11-22";
-      sha256 = "sha256-9+aYO1Az9kjKBxpjcSDDTtICWR3jTAy9Y+kQi96DX2A=";
+      rev = "f7fe6f1a86f3ad5e773a22e301b844ac08938c83";
+      rev-version = "24.0.0-unstable-2026-11-29";
+      sha256 = "sha256-wF2fY6PCgLBEQZt4gjGhtvc2X6nQR77TOIPdpgUwDf0=";
     };
   }
   // llvmVersions;

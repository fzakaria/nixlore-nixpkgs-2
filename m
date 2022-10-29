From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blueprint-compiler: python3 should be nativeBuildInputs (cross fix)
Date: Sat, 29 Oct 2022 17:26:31 +0000
Message-ID: <198502.patch.138394cb3a63@nixpkgs.nixlore.dev>
In-Reply-To: <198502@nixpkgs.nixlore.dev>
References: <198502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198502/commits/138394cb3a6368fde5cda4f15bbb7341bc88f6bd
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/blueprint/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
index 8b595fc9c0ac..d287e59ee895 100644
--- a/pkgs/development/compilers/blueprint/default.nix
+++ b/pkgs/development/compilers/blueprint/default.nix
@@ -25,9 +25,6 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     meson
     ninja
-  ];
-
-  buildInputs = [
     python3
   ];
 

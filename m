From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/61] flashlight fix opencl to opencl-clang
Date: Mon, 30 Jan 2023 10:01:59 +0000
Message-ID: <213532.patch.c09584dd5f9e@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/c09584dd5f9ecaf3384196d90ba480c826fae936
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/science/math/flashlight/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/math/flashlight/default.nix b/pkgs/development/libraries/science/math/flashlight/default.nix
index c157262ea4a7..b97ffdb8b3dd 100644
--- a/pkgs/development/libraries/science/math/flashlight/default.nix
+++ b/pkgs/development/libraries/science/math/flashlight/default.nix
@@ -9,7 +9,7 @@
 , oneDNN
 , mkl
 , mpi
-, opencl
+, opencl-clang
 , cudaPackages
 }:
 
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     oneDNN
     mkl
     mpi
-    opencl
+    opencl-clang
     cudaPackages.cudnn
   ];
 

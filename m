From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/61] flashlight 0.3.2 fix deps
Date: Mon, 30 Jan 2023 10:02:02 +0000
Message-ID: <213532.patch.7c2b458f52ae@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/7c2b458f52aeb4789279cfcd3f2a157f26b7556f
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/flashlight/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/flashlight/default.nix b/pkgs/development/libraries/science/math/flashlight/default.nix
index 82d66a523d18..591b2ca25404 100644
--- a/pkgs/development/libraries/science/math/flashlight/default.nix
+++ b/pkgs/development/libraries/science/math/flashlight/default.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     oneDNN
     mkl
     mpi
-    cudaPackages.cudnn
+    cudaPackages.cuda_nvcc
     opencl
   ];
 

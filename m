From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/61] flashlight add cudnn
Date: Mon, 30 Jan 2023 10:01:58 +0000
Message-ID: <213532.patch.20e67d024834@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/20e67d024834621a1d185502131f87e43c002d81
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/flashlight/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/science/math/flashlight/default.nix b/pkgs/development/libraries/science/math/flashlight/default.nix
index 198439d965f1..c157262ea4a7 100644
--- a/pkgs/development/libraries/science/math/flashlight/default.nix
+++ b/pkgs/development/libraries/science/math/flashlight/default.nix
@@ -10,6 +10,7 @@
 , mkl
 , mpi
 , opencl
+, cudaPackages
 }:
 
 stdenv.mkDerivation rec {
@@ -36,6 +37,7 @@ stdenv.mkDerivation rec {
     mkl
     mpi
     opencl
+    cudaPackages.cudnn
   ];
 
   # workaround for https://github.com/NixOS/nixpkgs/issues/213585

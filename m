From: "Serge K" <newkozlukov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] nvidia-thrust: one-liner meta.description
Date: Tue, 12 Apr 2022 14:49:51 +0000
Message-ID: <168380.patch.22eaf090a178@nixpkgs.nixlore.dev>
In-Reply-To: <168380@nixpkgs.nixlore.dev>
References: <168380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168380/commits/22eaf090a17873ad103fd585ed10c4a0ce2acdd9
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Samuel Ainsworth <skainsworth@gmail.com>
---
 pkgs/development/libraries/nvidia-thrust/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/nvidia-thrust/default.nix b/pkgs/development/libraries/nvidia-thrust/default.nix
index f8b7518cd081..1c673837c28c 100644
--- a/pkgs/development/libraries/nvidia-thrust/default.nix
+++ b/pkgs/development/libraries/nvidia-thrust/default.nix
@@ -71,10 +71,7 @@ stdenv.mkDerivation {
   };
 
   meta = with lib; {
-    description = ''
-      A high-level C++ parallel algorithms library
-      that builds on top of CUDA, TBB, OpenMP, etc.
-    '';
+    description = "A high-level C++ parallel algorithms library that builds on top of CUDA, TBB, OpenMP, etc";
     homepage = "https://github.com/NVIDIA/thrust";
     license = licenses.asl20;
     platforms = platforms.unix;

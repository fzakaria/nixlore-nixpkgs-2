From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cutensor_cudatoolkit_11: maintain same version as cudatoolkit_11
Date: Sat, 04 Sep 2021 06:16:33 +0000
Message-ID: <136655.patch.512b0ffc64e9@nixpkgs.nixlore.dev>
In-Reply-To: <136655@nixpkgs.nixlore.dev>
References: <136655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136655/commits/512b0ffc64e9496a508e5b5fa308e966e2efa95d
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: r-burns <52847440+r-burns@users.noreply.github.com>
---
 pkgs/development/libraries/science/math/cutensor/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/cutensor/default.nix b/pkgs/development/libraries/science/math/cutensor/default.nix
index 928d3103eeb2..b8f4475ce122 100644
--- a/pkgs/development/libraries/science/math/cutensor/default.nix
+++ b/pkgs/development/libraries/science/math/cutensor/default.nix
@@ -41,5 +41,5 @@ rec {
     cudatoolkit = cudatoolkit_11_4;
   };
 
-  cutensor_cudatoolkit_11 = cutensor_cudatoolkit_11_4;
+  cutensor_cudatoolkit_11 = cutensor_cudatoolkit_11_2;
 }

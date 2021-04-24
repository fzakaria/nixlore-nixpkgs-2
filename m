From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_06/11]_python3Packages.detectron2:_0.5_=E2=86=92_0.6?=
Date: Sat, 24 Apr 2021 11:30:48 +0000
Message-ID: <120517.patch.6a5aeece3702@nixpkgs.nixlore.dev>
In-Reply-To: <120517@nixpkgs.nixlore.dev>
References: <120517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120517/commits/6a5aeece370248084c9978ceb8bb77a9aafb3157
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/detectron2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/detectron2/default.nix b/pkgs/development/python-modules/detectron2/default.nix
index 570e9176f878..6f89e29677b0 100644
--- a/pkgs/development/python-modules/detectron2/default.nix
+++ b/pkgs/development/python-modules/detectron2/default.nix
@@ -22,13 +22,13 @@
 
 buildPythonPackage rec {
   name = "detectron2";
-  version = "0.5";
+  version = "0.6";
 
   src = fetchFromGitHub {
     owner = "facebookresearch";
     repo = name;
     rev = "v${version}";
-    sha256 = "15fvf38vaxmnf5yhnn0dk9smf9gmkbs3mp1jfpxzxh4s3r05fvgd";
+    sha256 = "1w6cgvc8r2lwr72yxicls650jr46nriv1csivp2va9k1km8jx2sf";
   };
 
   patchPhase = ''

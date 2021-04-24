From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_09/11]_fixup!_python3Packages.detectron2:_0.5_=E2=86=92_?= =?utf-8?q?0.6?=
Date: Sat, 24 Apr 2021 11:30:51 +0000
Message-ID: <120517.patch.de9d4c3bb43e@nixpkgs.nixlore.dev>
In-Reply-To: <120517@nixpkgs.nixlore.dev>
References: <120517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120517/commits/de9d4c3bb43e491f9d875d503d209ef9d15e656f
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/detectron2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/detectron2/default.nix b/pkgs/development/python-modules/detectron2/default.nix
index 6f89e29677b0..29856ac9aae7 100644
--- a/pkgs/development/python-modules/detectron2/default.nix
+++ b/pkgs/development/python-modules/detectron2/default.nix
@@ -13,7 +13,7 @@
 , pycocotools
 , pydot
 , pytest
-, pytorch
+, torch
 , pyyaml
 , tensorflow-tensorboard
 , tqdm
@@ -45,7 +45,7 @@ buildPythonPackage rec {
     omegaconf
     pybind11
     pyyaml
-    pytorch
+    torch
     pydot
     tqdm
     cloudpickle

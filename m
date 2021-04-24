From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_10/11]_fixup!_fixup!_python3Packages.detectron2:_0.5_?= =?utf-8?q?=E2=86=92_0.6?=
Date: Sat, 24 Apr 2021 11:30:52 +0000
Message-ID: <120517.patch.d30008be1110@nixpkgs.nixlore.dev>
In-Reply-To: <120517@nixpkgs.nixlore.dev>
References: <120517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120517/commits/d30008be1110dfc39ad1f70d60ca07ab89272d58
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/detectron2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/detectron2/default.nix b/pkgs/development/python-modules/detectron2/default.nix
index 29856ac9aae7..d43537d1a84f 100644
--- a/pkgs/development/python-modules/detectron2/default.nix
+++ b/pkgs/development/python-modules/detectron2/default.nix
@@ -15,7 +15,7 @@
 , pytest
 , torch
 , pyyaml
-, tensorflow-tensorboard
+, tensorboard
 , tqdm
 , which
 }:
@@ -52,7 +52,7 @@ buildPythonPackage rec {
     fvcore
     matplotlib
     pycocotools
-    tensorflow-tensorboard
+    tensorboard
     hydra-core
   ];
 

From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.grad-cam: Fix alias-free eval
Date: Wed, 22 Feb 2023 13:21:02 +0000
Message-ID: <217689.patch.4c3da7bcb3a1@nixpkgs.nixlore.dev>
In-Reply-To: <217689@nixpkgs.nixlore.dev>
References: <217689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217689/commits/4c3da7bcb3a1da51848a1f1e89e1754adc7d8cdd
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scikitlearn -> scikit-learn on 2021-07-21
---
 pkgs/development/python-modules/grad-cam/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grad-cam/default.nix b/pkgs/development/python-modules/grad-cam/default.nix
index 4e43915c86df..bdfa8c0e49c0 100644
--- a/pkgs/development/python-modules/grad-cam/default.nix
+++ b/pkgs/development/python-modules/grad-cam/default.nix
@@ -6,7 +6,7 @@
 , numpy
 , opencv4
 , pillow
-, scikitlearn
+, scikit-learn
 , torch
 , torchvision
 , ttach
@@ -33,7 +33,7 @@ buildPythonPackage rec {
     numpy
     opencv4
     pillow
-    scikitlearn
+    scikit-learn
     torchvision
     ttach
     tqdm

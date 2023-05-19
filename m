From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omrdatasettools,muscima: rename scikit-image
Date: Fri, 19 May 2023 17:57:04 +0000
Message-ID: <232867.patch.aca056ff3755@nixpkgs.nixlore.dev>
In-Reply-To: <232867@nixpkgs.nixlore.dev>
References: <232867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232867/commits/aca056ff37550920ed737b67f01170726bc5caca
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/muscima/default.nix         | 4 ++--
 pkgs/development/python-modules/omrdatasettools/default.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/muscima/default.nix b/pkgs/development/python-modules/muscima/default.nix
index f13cbecb7b70..37eb4950bfb7 100644
--- a/pkgs/development/python-modules/muscima/default.nix
+++ b/pkgs/development/python-modules/muscima/default.nix
@@ -5,7 +5,7 @@
 , matplotlib
 , numpy
 , pytestCheckHook
-, scikitimage
+, scikit-image
 , scikit-learn
 }:
 
@@ -28,7 +28,7 @@ buildPythonPackage {
   propagatedBuildInputs = [
     lxml
     numpy
-    scikitimage
+    scikit-image
     scikit-learn
     matplotlib
   ];
diff --git a/pkgs/development/python-modules/omrdatasettools/default.nix b/pkgs/development/python-modules/omrdatasettools/default.nix
index cf2e91382de4..4448a686e1a9 100644
--- a/pkgs/development/python-modules/omrdatasettools/default.nix
+++ b/pkgs/development/python-modules/omrdatasettools/default.nix
@@ -9,7 +9,7 @@
 , numpy
 , pillow
 , pytestCheckHook
-, scikitimage
+, scikit-image
 , sphinx-rtd-theme
 , sympy
 , pandas
@@ -29,7 +29,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     pillow
-    scikitimage
+    scikit-image
     h5py
     pyhamcrest
     muscima

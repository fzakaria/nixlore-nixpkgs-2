From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mung: fix scikit-image name
Date: Fri, 19 May 2023 17:48:54 +0000
Message-ID: <232864.patch.7ae9a372d9b7@nixpkgs.nixlore.dev>
In-Reply-To: <232864@nixpkgs.nixlore.dev>
References: <232864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232864/commits/7ae9a372d9b79e0fa5b299fedd5bf324ced051a6
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mung/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mung/default.nix b/pkgs/development/python-modules/mung/default.nix
index 2ec14dc4c91d..0e5528c112df 100644
--- a/pkgs/development/python-modules/mung/default.nix
+++ b/pkgs/development/python-modules/mung/default.nix
@@ -6,7 +6,7 @@
 , midiutil
 , numpy
 , pytestCheckHook
-, scikitimage
+, scikit-image
 , scikit-learn
 }:
 let
@@ -28,7 +28,7 @@ buildPythonPackage {
   propagatedBuildInputs = [
     lxml
     numpy
-    scikitimage
+    scikit-image
     scikit-learn
     matplotlib
     midiutil

From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.greenlet: 2.0.2 -> 3.0.0
Date: Tue, 03 Oct 2023 08:13:36 +0000
Message-ID: <258759.patch.640b268164ff@nixpkgs.nixlore.dev>
In-Reply-To: <258759@nixpkgs.nixlore.dev>
References: <258759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258759/commits/640b268164ff95c76067037d9aa8c5fe44261717
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/development/python-modules/greenlet/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/greenlet/default.nix b/pkgs/development/python-modules/greenlet/default.nix
index 3c5049a8a619..bfbf5db0ad9d 100644
--- a/pkgs/development/python-modules/greenlet/default.nix
+++ b/pkgs/development/python-modules/greenlet/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, isPyPy
 , objgraph
 , psutil
 , pytestCheckHook
@@ -10,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "greenlet";
-  version = "2.0.2";
+  version = "3.0.0";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-58jcE699sJe+1koFHS3Unp8K9JXCaZXACp7oQmkNNMA=";
+    hash = "sha256-GYNOP5H0hUQq3B7kQBcexdmkhAofe9Xtl4M1RHGc4Qs=";
   };
 
   nativeCheckInputs = [

From: "Nikolay Mokrinsky" <me@mokrinsky.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.ansible: 7.2.0 -> 8.0.0
Date: Wed, 31 May 2023 15:48:35 +0000
Message-ID: <235220.patch.a0c1804f5992@nixpkgs.nixlore.dev>
In-Reply-To: <235220@nixpkgs.nixlore.dev>
References: <235220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235220/commits/a0c1804f59923be3c02428983a9495d08135f165
X-GitHub-Login: mokrinsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/default.nix b/pkgs/development/python-modules/ansible/default.nix
index c4a355d64850..3d40785170de 100644
--- a/pkgs/development/python-modules/ansible/default.nix
+++ b/pkgs/development/python-modules/ansible/default.nix
@@ -20,17 +20,17 @@
 
 let
   pname = "ansible";
-  version = "7.2.0";
+  version = "8.0.0";
 in
 buildPythonPackage {
   inherit pname version;
   format = "setuptools";
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-YOLBpY8c6zShkLfDgPezOG0ec2kGGVSx+LjKPfdgY8w=";
+    hash = "sha256-hnDHxGAhwYjKwjXp/eetrbs8OAwkNqOwwcSTxLoQvKs=";
   };
 
   postPatch = ''

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.flask-httpauth: 4.7.0 -> 4.8.0
Date: Thu, 27 Apr 2023 23:36:26 +0000
Message-ID: <228620.patch.5bb2db672fe9@nixpkgs.nixlore.dev>
In-Reply-To: <228620@nixpkgs.nixlore.dev>
References: <228620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228620/commits/5bb2db672fe9e7da8085ba6bd1b622c32ca4a0ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-httpauth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-httpauth/default.nix b/pkgs/development/python-modules/flask-httpauth/default.nix
index c96555c756e4..77b915096de6 100644
--- a/pkgs/development/python-modules/flask-httpauth/default.nix
+++ b/pkgs/development/python-modules/flask-httpauth/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "flask-httpauth";
-  version = "4.7.0";
+  version = "4.8.0";
   format = "pyproject";
 
   disabled = python.pythonOlder "3";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "Flask-HTTPAuth";
     version = version;
-    hash = "sha256-9xmee60g1baLPwtivd/KdjfFUIfp0C9gWuJuDeR5/ZQ=";
+    hash = "sha256-ZlaKBbxzlCxl8eIgGudGKVgW3ACe3YS0gsRMdY11CXo=";
   };
 
   nativeBuildInputs = [

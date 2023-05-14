From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] flask-appbuilder: 4.2.1 -> 4.3.1
Date: Sun, 14 May 2023 22:23:53 +0000
Message-ID: <231944.patch.daae65a6fab0@nixpkgs.nixlore.dev>
In-Reply-To: <231944@nixpkgs.nixlore.dev>
References: <231944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231944/commits/daae65a6fab034abb7674fd435845e9afb8b2474
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/flask-appbuilder/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-appbuilder/default.nix b/pkgs/development/python-modules/flask-appbuilder/default.nix
index c9c4bbff7262..b4f5c63d643d 100644
--- a/pkgs/development/python-modules/flask-appbuilder/default.nix
+++ b/pkgs/development/python-modules/flask-appbuilder/default.nix
@@ -7,6 +7,7 @@
 , email-validator
 , flask
 , flask-babel
+, flask-limiter
 , flask-login
 , flask-openid
 , flask-sqlalchemy
@@ -26,7 +27,7 @@
 
 buildPythonPackage rec {
   pname = "flask-appbuilder";
-  version = "4.2.1";
+  version = "4.3.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -34,7 +35,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "Flask-AppBuilder";
     inherit version;
-    hash = "sha256-rZbu0Bif5pOa/zu6MCrbGJpkqUdYzWyVgp6tqRzGyIc=";
+    hash = "sha256-FP92HEGOsufHtaIySqDiScD3QUu3iQhWdtvkOecUvuI=";
   };
 
   propagatedBuildInputs = [
@@ -44,6 +45,7 @@ buildPythonPackage rec {
     email-validator
     flask
     flask-babel
+    flask-limiter
     flask-login
     flask-openid
     flask-sqlalchemy

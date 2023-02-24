From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python310Packages.flask-autoindex: normalize pname
Date: Fri, 24 Feb 2023 10:42:36 +0000
Message-ID: <218001.patch.0bc6b3e99770@nixpkgs.nixlore.dev>
In-Reply-To: <218001@nixpkgs.nixlore.dev>
References: <218001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218001/commits/0bc6b3e997704f0ce3579cf434cab07b2e6c8d89
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flask-autoindex/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask-autoindex/default.nix b/pkgs/development/python-modules/flask-autoindex/default.nix
index fff8859e86e0..ee6259d1e901 100644
--- a/pkgs/development/python-modules/flask-autoindex/default.nix
+++ b/pkgs/development/python-modules/flask-autoindex/default.nix
@@ -9,11 +9,12 @@
 }:
 
 buildPythonPackage rec {
-  pname = "Flask-AutoIndex";
+  pname = "flask-autoindex";
   version = "0.6.6";
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "Flask-AutoIndex";
+    inherit version;
     sha256 = "ea319f7ccadf68ddf98d940002066278c779323644f9944b300066d50e2effc7";
   };
 

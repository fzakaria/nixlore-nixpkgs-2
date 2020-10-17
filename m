From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/4]_python37Packages.pyexcel-ods:_0.5.6_=E2=86=92_0.6.0?=
Date: Sat, 17 Oct 2020 00:18:26 +0000
Message-ID: <100778.patch.2ddb83c76d7b@nixpkgs.nixlore.dev>
In-Reply-To: <100778@nixpkgs.nixlore.dev>
References: <100778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100778/commits/2ddb83c76d7b398cf00d0aead2fd83bc0ea92aa3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pyexcel/pyexcel-ods/compare/v0.5.6...v0.6.0
---
 pkgs/development/python-modules/pyexcel-ods/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyexcel-ods/default.nix b/pkgs/development/python-modules/pyexcel-ods/default.nix
index 9e5b32ea8671..b923932ec574 100644
--- a/pkgs/development/python-modules/pyexcel-ods/default.nix
+++ b/pkgs/development/python-modules/pyexcel-ods/default.nix
@@ -11,11 +11,11 @@
 
 buildPythonPackage rec {
   pname = "pyexcel-ods";
-  version = "0.5.6";
+  version = "0.6.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "O+Uv2KrdvYvJKG9+sUj0VT1MlyUtaVw6nse5XmZmoiM=";
+    sha256 = "f61b56515fd4ccd4687f0a112422f74ce8535247ad2da49db90038d7e3ed397c";
   };
 
   propagatedBuildInputs = [

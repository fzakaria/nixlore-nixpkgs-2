From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] python3.pkgs.aioresponses: 0.7.1 -> 0.7.2
Date: Fri, 05 Mar 2021 13:59:13 +0000
Message-ID: <115189.patch.ee15c78aeffb@nixpkgs.nixlore.dev>
In-Reply-To: <115189@nixpkgs.nixlore.dev>
References: <115189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115189/commits/ee15c78aeffb5cc8e5713f5bfd0da35357b04bd6
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes the build of pantalaimon
---
 pkgs/development/python-modules/aioresponses/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioresponses/default.nix b/pkgs/development/python-modules/aioresponses/default.nix
index 6a0d69371a8e..e9153437f02e 100644
--- a/pkgs/development/python-modules/aioresponses/default.nix
+++ b/pkgs/development/python-modules/aioresponses/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "aioresponses";
-  version = "0.7.1";
+  version = "0.7.2";
   disabled = pythonOlder "3.5";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "f65bba2be1e9a4997ee166bc0161a50be0fef7350ad09e6afdb2adccf74dfefe";
+    sha256 = "16p8mdyfirddrsay62ji7rwcrqmmzxzf2isdbfm9cj5p338rbr42";
   };
 
   nativeBuildInputs = [

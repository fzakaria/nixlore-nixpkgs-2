From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.hass-nabucasa: 0.54.0 -> 0.54.1
Date: Fri, 08 Jul 2022 11:34:26 +0000
Message-ID: <180698.patch.9432a9cb9928@nixpkgs.nixlore.dev>
In-Reply-To: <180698@nixpkgs.nixlore.dev>
References: <180698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180698/commits/9432a9cb99289a9e2718c239c5c7b1230c2ad4d5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hass-nabucasa/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hass-nabucasa/default.nix b/pkgs/development/python-modules/hass-nabucasa/default.nix
index 3b0531084244..36b626e4dc02 100644
--- a/pkgs/development/python-modules/hass-nabucasa/default.nix
+++ b/pkgs/development/python-modules/hass-nabucasa/default.nix
@@ -2,7 +2,7 @@
 , acme
 , aiohttp
 , asynctest
-, atomicwrites
+, atomicwrites-homeassistant
 , attrs
 , buildPythonPackage
 , fetchFromGitHub
@@ -15,13 +15,13 @@
 
 buildPythonPackage rec {
   pname = "hass-nabucasa";
-  version = "0.54.0";
+  version = "0.54.1";
 
   src = fetchFromGitHub {
     owner = "nabucasa";
     repo = pname;
     rev = version;
-    sha256 = "sha256-UL7HPmii65p+WO22y0qv8zq3yICKarRORqE+FK1u7OE=";
+    sha256 = "sha256-usxyONJZQOfLWtfuGUOOHL/Js2ROo7nODqgw++LgTis=";
   };
 
   postPatch = ''
@@ -35,7 +35,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     acme
     aiohttp
-    atomicwrites
+    atomicwrites-homeassistant
     attrs
     pycognito
     snitun

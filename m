From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.yolink-api: 0.2.4 -> 0.2.8
Date: Thu, 05 Jan 2023 21:12:44 +0000
Message-ID: <209222.patch.52bb8d0e7eff@nixpkgs.nixlore.dev>
In-Reply-To: <209222@nixpkgs.nixlore.dev>
References: <209222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209222/commits/52bb8d0e7eff572cc64265cb56c8a3dc9931f283
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/YoSmart-Inc/yolink-api/compare/refs/tags/v0.2.4...v0.2.8

Changelog: https://github.com/YoSmart-Inc/yolink-api/releases/tag/v0.2.8
---
 pkgs/development/python-modules/yolink-api/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yolink-api/default.nix b/pkgs/development/python-modules/yolink-api/default.nix
index 8e8c4ea1ce9d..94c22cb2961b 100644
--- a/pkgs/development/python-modules/yolink-api/default.nix
+++ b/pkgs/development/python-modules/yolink-api/default.nix
@@ -1,5 +1,6 @@
 { lib
 , aiohttp
+, asyncio-mqtt
 , buildPythonPackage
 , fetchFromGitHub
 , paho-mqtt
@@ -10,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "yolink-api";
-  version = "0.2.4";
+  version = "0.2.8";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -19,11 +20,12 @@ buildPythonPackage rec {
     owner = "YoSmart-Inc";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-zkZpP5X5D9BkR5ny43tJsjBRhF6XZ6Q2VvOiI+QUcfA=";
+    hash = "sha256-dcuP2VPAp3Na1o9DV3bPejCrtaIxvt+g/vRaQYqI67Q=";
   };
 
   propagatedBuildInputs = [
     aiohttp
+    asyncio-mqtt
     paho-mqtt
     pydantic
     tenacity

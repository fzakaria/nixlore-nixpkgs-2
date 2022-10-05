From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] python3Packages.zigpy: 0.50.3 -> 0.51.2
Date: Wed, 05 Oct 2022 20:22:23 +0000
Message-ID: <194640.patch.f5f2829041fd@nixpkgs.nixlore.dev>
In-Reply-To: <194640@nixpkgs.nixlore.dev>
References: <194640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194640/commits/f5f2829041fdaa8eac9af6770396e7772a4a67e7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zigpy/zigpy/releases/tag/0.51.2
https://github.com/zigpy/zigpy/releases/tag/0.51.1
https://github.com/zigpy/zigpy/releases/tag/0.51.0
---
 pkgs/development/python-modules/zigpy/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy/default.nix b/pkgs/development/python-modules/zigpy/default.nix
index 6f147990174e..242c9ff95b1e 100644
--- a/pkgs/development/python-modules/zigpy/default.nix
+++ b/pkgs/development/python-modules/zigpy/default.nix
@@ -8,6 +8,7 @@
 , freezegun
 , fetchFromGitHub
 , pycryptodome
+, pyserial-asyncio
 , pytest-aiohttp
 , pytest-timeout
 , pytestCheckHook
@@ -17,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "zigpy";
-  version = "0.50.3";
+  version = "0.51.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -26,7 +27,7 @@ buildPythonPackage rec {
     owner = "zigpy";
     repo = "zigpy";
     rev = "refs/tags/${version}";
-    hash = "sha256-Od5BEi5Cu1Gzd4ZkPc2lfmsEZoqsxqiUKqZ2vkW/8sE=";
+    hash = "sha256-6JHj75ntbW3Pu4P6/nw0/xhZ+fZCfpNCzB1ZB7WJ0jY=";
   };
 
   propagatedBuildInputs = [
@@ -34,6 +35,7 @@ buildPythonPackage rec {
     aiosqlite
     crccheck
     cryptography
+    pyserial-asyncio
     pycryptodome
     voluptuous
   ];

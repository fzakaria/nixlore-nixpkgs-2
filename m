From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python311Packages.smbus2: 0.4.2 -> 0.4.3
Date: Sat, 26 Aug 2023 08:07:48 +0000
Message-ID: <251541.patch.bad873c04766@nixpkgs.nixlore.dev>
In-Reply-To: <251541@nixpkgs.nixlore.dev>
References: <251541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251541/commits/bad873c04766b2749733918a301ae46202a53396
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kplindegaard/smbus2/compare/refs/tags/0.4.2...0.4.3
---
 pkgs/development/python-modules/smbus2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smbus2/default.nix b/pkgs/development/python-modules/smbus2/default.nix
index ba36c02e6962b..0a3c81a0698a0 100644
--- a/pkgs/development/python-modules/smbus2/default.nix
+++ b/pkgs/development/python-modules/smbus2/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "smbus2";
-  version = "0.4.2";
+  version = "0.4.3";
 
   disabled = pythonOlder "3.6";
 
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "kplindegaard";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-6JzFbhUq8XR1nYkadPeYqItcLZDIFAwTe3BriEW2nVI=";
+    hash = "sha256-tjJurJzDn0ATiYY3Xo66lwUs98/7ZLG3d4+h1prVHAI=";
   };
 
   nativeCheckInputs = [

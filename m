From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/29] python3Packages.zigpy-znp: 0.9.1 -> 0.9.2
Date: Thu, 08 Dec 2022 00:16:05 +0000
Message-ID: <205071.patch.977807cf4727@nixpkgs.nixlore.dev>
In-Reply-To: <205071@nixpkgs.nixlore.dev>
References: <205071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205071/commits/977807cf472705d44e9273cdccbcbd1aeb0e914a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zigpy/zigpy-znp/compare/refs/tags/v0.9.1...v0.9.2
---
 pkgs/development/python-modules/zigpy-znp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy-znp/default.nix b/pkgs/development/python-modules/zigpy-znp/default.nix
index 083805f8e7ee..b545752b4ef5 100644
--- a/pkgs/development/python-modules/zigpy-znp/default.nix
+++ b/pkgs/development/python-modules/zigpy-znp/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "zigpy-znp";
-  version = "0.9.1";
+  version = "0.9.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "zigpy";
     repo = pname;
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-32QSFBzYg+E++5euCWKgbF3/uLEn1uObenmR/Wv9XZc=";
+    sha256 = "sha256-orJDOnkZH9siDg8H8M8C0UTxJfWPTB+gBNtUM6s4F94=";
   };
 
   propagatedBuildInputs = [

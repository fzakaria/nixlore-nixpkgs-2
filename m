From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.adafruit-pureio: 1.1.9 -> 1.1.10
Date: Thu, 09 Feb 2023 12:10:26 +0000
Message-ID: <215504.patch.2c97f6229a96@nixpkgs.nixlore.dev>
In-Reply-To: <215504@nixpkgs.nixlore.dev>
References: <215504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215504/commits/2c97f6229a96f46eb8b10aaf24bae0e6842fcb8d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/adafruit/Adafruit_Python_PureIO/releases/tag/1.1.10
---
 pkgs/development/python-modules/adafruit-pureio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adafruit-pureio/default.nix b/pkgs/development/python-modules/adafruit-pureio/default.nix
index 0dea38c5b1f5..6d32b9530523 100644
--- a/pkgs/development/python-modules/adafruit-pureio/default.nix
+++ b/pkgs/development/python-modules/adafruit-pureio/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "adafruit-pureio";
-  version = "1.1.9";
+  version = "1.1.10";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "Adafruit_PureIO";
     inherit version;
-    sha256 = "0yd8hw676s7plq75gac4z0ilfcfydjkk3wv76bc73xy70zxj5brc";
+    hash = "sha256-EgaIN1PAlmMJ5tAtqXBnbpvHtQO7Sib3NuAXOfVqZLk=";
   };
 
   nativeBuildInputs = [

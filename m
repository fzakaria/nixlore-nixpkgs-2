From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/25] python3Packages.pyatv: 0.10.0 -> 0.10.2
Date: Wed, 06 Jul 2022 21:11:48 +0000
Message-ID: <180400.patch.382f8d6a09a8@nixpkgs.nixlore.dev>
In-Reply-To: <180400@nixpkgs.nixlore.dev>
References: <180400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180400/commits/382f8d6a09a827e50c40762f23b863e103d8ee1e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyatv/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyatv/default.nix b/pkgs/development/python-modules/pyatv/default.nix
index 3fbc68dac58e..9454755f5cf1 100644
--- a/pkgs/development/python-modules/pyatv/default.nix
+++ b/pkgs/development/python-modules/pyatv/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , aiohttp
 , bitarray
+, chacha20poly1305-reuseable
 , cryptography
 , deepdiff
 , fetchFromGitHub
@@ -21,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "pyatv";
-  version = "0.10.0";
+  version = "0.10.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -30,7 +31,7 @@ buildPythonPackage rec {
     owner = "postlund";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-aYNBFtsnSg3PORq72U0PXPFCTVj2+8D2TS3nMau55t4=";
+    sha256 = "sha256-70bimFWsby2x8wBRH5CZgg9Xjw8n+xfhW07rOG9Pk0s=";
   };
 
   postPatch = ''
@@ -45,6 +46,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     aiohttp
     bitarray
+    chacha20poly1305-reuseable
     cryptography
     mediafile
     miniaudio

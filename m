From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.adafruit-platformdetect: update pname
Date: Fri, 26 Mar 2021 11:10:01 +0000
Message-ID: <117682.patch.b73d6a07ceae@nixpkgs.nixlore.dev>
In-Reply-To: <117682@nixpkgs.nixlore.dev>
References: <117682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117682/commits/b73d6a07ceae8a75a09336b0a3e8d6ae5e61a10f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/adafruit-platformdetect/default.nix       | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adafruit-platformdetect/default.nix b/pkgs/development/python-modules/adafruit-platformdetect/default.nix
index 217cc09713f4..8f1b9d2ffce6 100644
--- a/pkgs/development/python-modules/adafruit-platformdetect/default.nix
+++ b/pkgs/development/python-modules/adafruit-platformdetect/default.nix
@@ -5,11 +5,12 @@
 }:
 
 buildPythonPackage rec {
-  pname = "Adafruit-PlatformDetect";
+  pname = "adafruit-platformdetect";
   version = "3.4.1";
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "Adafruit-PlatformDetect";
+    inherit version;
     sha256 = "31275dcf949c8b00598aaf2b0da65d970a0cba28e7cb45691d5f354b8e82fe85";
   };
 

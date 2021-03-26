From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.adafruit-platformdetect: update pname
Date: Fri, 26 Mar 2021 04:04:35 +0000
Message-ID: <117653.patch.751c2338bd3e@nixpkgs.nixlore.dev>
In-Reply-To: <117653@nixpkgs.nixlore.dev>
References: <117653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117653/commits/751c2338bd3e9b91479c20c68d58c6127655168b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/adafruit-platformdetect/default.nix       | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adafruit-platformdetect/default.nix b/pkgs/development/python-modules/adafruit-platformdetect/default.nix
index 217cc09713f4..31c146f8d9f9 100644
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
+    pname = "Adafruit-PlatformDetect"
+    inherit version;
     sha256 = "31275dcf949c8b00598aaf2b0da65d970a0cba28e7cb45691d5f354b8e82fe85";
   };
 

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pysyncobj: 0.3.11 -> 0.3.12
Date: Wed, 01 Feb 2023 07:03:18 +0000
Message-ID: <213921.patch.ecb25abd68dd@nixpkgs.nixlore.dev>
In-Reply-To: <213921@nixpkgs.nixlore.dev>
References: <213921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213921/commits/ecb25abd68dda582979b3e7ccd1f656053985230
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bakwc/PySyncObj/compare/refs/tags/0.3.11...0.3.12

Changelog: https://github.com/bakwc/PySyncObj/releases/tag/0.3.12
---
 pkgs/development/python-modules/pysyncobj/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysyncobj/default.nix b/pkgs/development/python-modules/pysyncobj/default.nix
index 58b4343ed8e0..d5623fff6313 100644
--- a/pkgs/development/python-modules/pysyncobj/default.nix
+++ b/pkgs/development/python-modules/pysyncobj/default.nix
@@ -6,7 +6,7 @@
 
 buildPythonPackage rec {
   pname = "pysyncobj";
-  version = "0.3.11";
+  version = "0.3.12";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "bakwc";
     repo = "PySyncObj";
     rev = "refs/tags/${version}";
-    hash = "sha256-MsyEDRla+okamffm78hoC2OwhjHLvCDQeZCzPZPbGy4=";
+    hash = "sha256-ZWzvvv13g/iypm+MIl5q0Y8ekqzZEY5upSTPk3MFTPI=";
   };
 
   # Tests require network features

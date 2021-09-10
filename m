From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.deprecated: 1.2.12 -> 1.2.13
Date: Fri, 10 Sep 2021 12:19:06 +0000
Message-ID: <137268.patch.c73570b668c4@nixpkgs.nixlore.dev>
In-Reply-To: <137268@nixpkgs.nixlore.dev>
References: <137268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137268/commits/c73570b668c44f602be8e25cde07b0f1d01475d3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/deprecated/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/deprecated/default.nix b/pkgs/development/python-modules/deprecated/default.nix
index 4cb4805b4ca4..f54d6f8cd13f 100644
--- a/pkgs/development/python-modules/deprecated/default.nix
+++ b/pkgs/development/python-modules/deprecated/default.nix
@@ -1,12 +1,17 @@
-{ lib, fetchPypi, buildPythonPackage, wrapt, pytest }:
+{ lib
+, fetchPypi
+, buildPythonPackage
+, wrapt
+, pytest
+}:
 
 buildPythonPackage rec {
   pname = "Deprecated";
-  version = "1.2.12";
+  version = "1.2.13";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "6d2de2de7931a968874481ef30208fd4e08da39177d61d3d4ebdf4366e7dbca1";
+    sha256 = "sha256-Q6xTNdqQwxwkugKK9TapHUHVP55pAd2wIbzFcs5E440=";
   };
 
   propagatedBuildInputs = [ wrapt ];

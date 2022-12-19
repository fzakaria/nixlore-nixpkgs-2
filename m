From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] python310Packages.yfinance: 0.1.90 -> 0.1.91
Date: Mon, 19 Dec 2022 08:52:53 +0000
Message-ID: <206821.patch.89dc2434b47b@nixpkgs.nixlore.dev>
In-Reply-To: <206821@nixpkgs.nixlore.dev>
References: <206821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206821/commits/89dc2434b47bd63e39e4c37b1aecfc0738f97bc4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ranaroussi/yfinance/blob/0.1.91/CHANGELOG.rst
---
 pkgs/development/python-modules/yfinance/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yfinance/default.nix b/pkgs/development/python-modules/yfinance/default.nix
index 9f2b9c7da011..0f3db2cce56d 100644
--- a/pkgs/development/python-modules/yfinance/default.nix
+++ b/pkgs/development/python-modules/yfinance/default.nix
@@ -1,6 +1,7 @@
 { lib
 , appdirs
 , buildPythonPackage
+, cryptography
 , fetchFromGitHub
 , multitasking
 , numpy
@@ -12,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "yfinance";
-  version = "0.1.90";
+  version = "0.1.91";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -21,11 +22,12 @@ buildPythonPackage rec {
     owner = "ranaroussi";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-iXgvHfS1/mbyORA8r2NN/nm17EeG+kin83nZTEXp5QU=";
+    hash = "sha256-/jNqd/cYtcapzAafIFoLqxCYcxrnmGuqtuquPowNtlM=";
   };
 
   propagatedBuildInputs = [
     appdirs
+    cryptography
     multitasking
     numpy
     pandas

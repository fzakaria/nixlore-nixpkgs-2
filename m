From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] python310Packages.yfinance: 0.1.92 -> 0.1.93
Date: Mon, 19 Dec 2022 08:52:55 +0000
Message-ID: <206821.patch.36da2f615f12@nixpkgs.nixlore.dev>
In-Reply-To: <206821@nixpkgs.nixlore.dev>
References: <206821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206821/commits/36da2f615f1273a03fa6334250fb91400070b547
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ranaroussi/yfinance/compare/refs/tags/0.1.92...0.1.93

Changelog: https://github.com/ranaroussi/yfinance/blob/0.1.93/CHANGELOG.rst
---
 pkgs/development/python-modules/yfinance/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yfinance/default.nix b/pkgs/development/python-modules/yfinance/default.nix
index 4780bba64d14..7a76ebeb8f28 100644
--- a/pkgs/development/python-modules/yfinance/default.nix
+++ b/pkgs/development/python-modules/yfinance/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "yfinance";
-  version = "0.1.92";
+  version = "0.1.93";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "ranaroussi";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-8KrfWdwTcxXMB+D5fmXMjw8pmAR1m+pguFIwSRNKtLU=";
+    hash = "sha256-AyuIngXReI4PX554SuGIgoQoklFieZiEZzeVBcvPvEk=";
   };
 
   propagatedBuildInputs = [

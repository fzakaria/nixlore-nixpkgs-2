From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python310Packages.yfinance: 0.1.86 -> 0.1.89
Date: Mon, 19 Dec 2022 08:52:51 +0000
Message-ID: <206821.patch.9c27ba3135c8@nixpkgs.nixlore.dev>
In-Reply-To: <206821@nixpkgs.nixlore.dev>
References: <206821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206821/commits/9c27ba3135c87304f852f62423819e130697a914
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ranaroussi/yfinance/compare/refs/tags/0.1.86...0.1.89

Changelog: https://github.com/ranaroussi/yfinance/blob/0.1.89/CHANGELOG.rst
---
 pkgs/development/python-modules/yfinance/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yfinance/default.nix b/pkgs/development/python-modules/yfinance/default.nix
index 72de40625d1f..3a7bafd38e30 100644
--- a/pkgs/development/python-modules/yfinance/default.nix
+++ b/pkgs/development/python-modules/yfinance/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "yfinance";
-  version = "0.1.86";
+  version = "0.1.89";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "ranaroussi";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-jlCqcaKQ8IFERAudNze37RJQzomN2wZCSGFNdMdu0Go=";
+    hash = "sha256-ok7PAC+m9MyQT8DaGR8Gz7E2C8SziVYKPhqSTgtG6Qg=";
   };
 
   propagatedBuildInputs = [

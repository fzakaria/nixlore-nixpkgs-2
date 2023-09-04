From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python311Packages.zeroconf: 0.94.0 -> 0.95.0
Date: Mon, 04 Sep 2023 21:05:38 +0000
Message-ID: <253317.patch.34398795e8d4@nixpkgs.nixlore.dev>
In-Reply-To: <253317@nixpkgs.nixlore.dev>
References: <253317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253317/commits/34398795e8d465a37e7e7d461b6b865c333503b4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jstasiak/python-zeroconf/compare/refs/tags/0.94.0...0.95.0

Changelog: https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.95.0
---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index c20aa6bd9fa0a..8996d11f74113 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.94.0";
+  version = "0.95.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "jstasiak";
     repo = "python-zeroconf";
     rev = "refs/tags/${version}";
-    hash = "sha256-7ZqnFL10tce/7EnMJSRRwTwTuAKX8q2ABKlsN7k22ms=";
+    hash = "sha256-Zn+WIrgRoBDWBEY74FTNFHSsNR2Xujay/at85OPNfrw=";
   };
 
   nativeBuildInputs = [

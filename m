From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python311Packages.zeroconf: 0.93.1 -> 0.94.0
Date: Mon, 04 Sep 2023 21:05:37 +0000
Message-ID: <253317.patch.5a02eb69db25@nixpkgs.nixlore.dev>
In-Reply-To: <253317@nixpkgs.nixlore.dev>
References: <253317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253317/commits/5a02eb69db253d8f80f166bbf297126002acbc59
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jstasiak/python-zeroconf/compare/refs/tags/0.93.1...0.94.0

Changelog: https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.94.0
---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index 6090a2b54fcfc..c20aa6bd9fa0a 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.93.1";
+  version = "0.94.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "jstasiak";
     repo = "python-zeroconf";
     rev = "refs/tags/${version}";
-    hash = "sha256-ixNh/pCt6e8x9n0wg7GBTwhm3PkmHQzd4CGmacWcAfY=";
+    hash = "sha256-7ZqnFL10tce/7EnMJSRRwTwTuAKX8q2ABKlsN7k22ms=";
   };
 
   nativeBuildInputs = [

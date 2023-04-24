From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.niko-home-control: 0.2.2 -> 0.3.0
Date: Mon, 24 Apr 2023 08:35:00 +0000
Message-ID: <227927.patch.98eea76fc676@nixpkgs.nixlore.dev>
In-Reply-To: <227927@nixpkgs.nixlore.dev>
References: <227927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227927/commits/98eea76fc676b3ca29bd795b3304b98f4d628916
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NoUseFreak/niko-home-control/compare/0.2.2...0.3.0
---
 pkgs/development/python-modules/niko-home-control/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/niko-home-control/default.nix b/pkgs/development/python-modules/niko-home-control/default.nix
index a7a696384dfb..46707205e863 100644
--- a/pkgs/development/python-modules/niko-home-control/default.nix
+++ b/pkgs/development/python-modules/niko-home-control/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "niko-home-control";
-  version = "0.2.2";
+  version = "0.3.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "NoUseFreak";
     repo = pname;
     rev = version;
-    sha256 = "0ah02dfnnbk98grvd180fp9rak5gpi58xiql1yyzig5pcbjidvk3";
+    sha256 = "sha256-n/uQAX2LgxeGTRF56+G5vm5wbeTQQQODV4EKaPgKw1k=";
   };
 
   propagatedBuildInputs = [

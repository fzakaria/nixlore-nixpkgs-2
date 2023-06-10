From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.xknxproject: 3.1.0 -> 3.1.1
Date: Sat, 10 Jun 2023 19:02:19 +0000
Message-ID: <237088.patch.ac5228f78668@nixpkgs.nixlore.dev>
In-Reply-To: <237088@nixpkgs.nixlore.dev>
References: <237088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237088/commits/ac5228f786683d606b3bc3e42649d0694eed30e5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/XKNX/xknxproject/compare/refs/tags/3.1.0...3.1.1

Changelog: https://github.com/XKNX/xknxproject/releases/tag/3.1.1
---
 pkgs/development/python-modules/xknxproject/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xknxproject/default.nix b/pkgs/development/python-modules/xknxproject/default.nix
index 907d796fb4b6..6aa5bc1b5558 100644
--- a/pkgs/development/python-modules/xknxproject/default.nix
+++ b/pkgs/development/python-modules/xknxproject/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "xknxproject";
-  version = "3.1.0";
+  version = "3.1.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "XKNX";
     repo = "xknxproject";
     rev = "refs/tags/${version}";
-    hash = "sha256-j9Bfzl1cYhmDV2Cw4/aobo6Uai50V5JrzQWrrkDm3lw=";
+    hash = "sha256-4FZJsw/x7yYPyAc26YTMWMzJuSGC3fkh3PunfUXmEUw=";
   };
 
   nativeBuildInputs = [

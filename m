From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.zwave-me-ws: 0.3.6 -> 0.4.2
Date: Sun, 09 Apr 2023 08:14:51 +0000
Message-ID: <225387.patch.8b1e0ff0e7a8@nixpkgs.nixlore.dev>
In-Reply-To: <225387@nixpkgs.nixlore.dev>
References: <225387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225387/commits/8b1e0ff0e7a82968f00ed6665c4956c2a2286f16
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Z-Wave-Me/zwave-me-ws/compare/refs/tags/v0.3.6...v0.4.2

Changelog: https://github.com/Z-Wave-Me/zwave-me-ws/releases/tag/v0.4.2
---
 pkgs/development/python-modules/zwave-me-ws/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zwave-me-ws/default.nix b/pkgs/development/python-modules/zwave-me-ws/default.nix
index 20f4379ddd6d..65e1b706642f 100644
--- a/pkgs/development/python-modules/zwave-me-ws/default.nix
+++ b/pkgs/development/python-modules/zwave-me-ws/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "zwave-me-ws";
-  version = "0.3.6";
+  version = "0.4.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "Z-Wave-Me";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-d/Y2rZArBywTQE1vsE/B5bEPb48kcEqhDP/xfxJBzJs=";
+    hash = "sha256-Wo67G5jzNDl+70+pXEwCw4vck3Dlh7ClpPO6T7RYdBc=";
   };
 
   nativeBuildInputs = [

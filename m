From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.kornia: 0.6.11 -> 0.6.12
Date: Mon, 01 May 2023 20:18:43 +0000
Message-ID: <229360.patch.965ca25828ff@nixpkgs.nixlore.dev>
In-Reply-To: <229360@nixpkgs.nixlore.dev>
References: <229360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229360/commits/965ca25828ff1e88370ecf99fb8a4814e753d88a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kornia/kornia/compare/refs/tags/v0.6.11...v0.6.12
---
 pkgs/development/python-modules/kornia/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kornia/default.nix b/pkgs/development/python-modules/kornia/default.nix
index 3a3a0af8c33e..def02a80c456 100644
--- a/pkgs/development/python-modules/kornia/default.nix
+++ b/pkgs/development/python-modules/kornia/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "kornia";
-  version = "0.6.11";
+  version = "0.6.12";
   format = "pyproject";
   disabled = pythonOlder "3.7";
 
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = pname;
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-APqITIt2P+16qp27dwLoAq9vY5CYpd49IWfYHTcZTSI=";
+    hash = "sha256-qLJos1ivEws/jFK4j0Kp1ij9J9ZwCoHFRYXnlYxwPFY=";
   };
 
   propagatedBuildInputs = [

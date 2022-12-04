From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.aiolookin: 0.1.1 -> 1.0.0
Date: Sun, 04 Dec 2022 10:26:44 +0000
Message-ID: <204439.patch.dae6f9c7a828@nixpkgs.nixlore.dev>
In-Reply-To: <204439@nixpkgs.nixlore.dev>
References: <204439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204439/commits/dae6f9c7a828ea93cbcd8a5c29b2750e695874d2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ANMalko/aiolookin/compare/refs/tags/v0.1.1...v1.0.0

Changelog: https://github.com/ANMalko/aiolookin/blob/v1.0.0/CHANGELOG.md
---
 pkgs/development/python-modules/aiolookin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiolookin/default.nix b/pkgs/development/python-modules/aiolookin/default.nix
index 5a97d4fc342c..3bd5d6ecf5a5 100644
--- a/pkgs/development/python-modules/aiolookin/default.nix
+++ b/pkgs/development/python-modules/aiolookin/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "aiolookin";
-  version = "0.1.1";
+  version = "1.0.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "ANMalko";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-xFxkhKM/lX/kSg709wID7HlkfNKDlOcL3STUZOrHZJ8=";
+    hash = "sha256-G3/lUgV60CMLskUo83TlvLLIfJtu5DEz+94mdVI4OrI=";
   };
 
   propagatedBuildInputs = [

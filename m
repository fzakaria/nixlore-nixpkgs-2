From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.pre-commit-hooks: 4.3.0 -> 4.4.0
Date: Sun, 18 Dec 2022 20:40:37 +0000
Message-ID: <206758.patch.b4dd2e11c9a4@nixpkgs.nixlore.dev>
In-Reply-To: <206758@nixpkgs.nixlore.dev>
References: <206758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206758/commits/b4dd2e11c9a4a7f8c9417ea67a4f89319909af6e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pre-commit/pre-commit-hooks/compare/refs/tags/v4.3.0...v4.4.0

Changelog: https://github.com/pre-commit/pre-commit-hooks/blob/v4.4.0/CHANGELOG.md
---
 pkgs/development/python-modules/pre-commit-hooks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pre-commit-hooks/default.nix b/pkgs/development/python-modules/pre-commit-hooks/default.nix
index 7d335eb4c128..23d4c3f7f5f4 100644
--- a/pkgs/development/python-modules/pre-commit-hooks/default.nix
+++ b/pkgs/development/python-modules/pre-commit-hooks/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "pre-commit-hooks";
-  version = "4.3.0";
+  version = "4.4.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "pre-commit";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-qdsSM+7ScSfxhmLAqwi1iraGHrhb5NBee/j+TKr2WUA=";
+    hash = "sha256-V23pgHQ9GdZ2mukFEMAhkp+dl/CQTGxWHAhF7s1VvHo=";
   };
 
   propagatedBuildInputs = [

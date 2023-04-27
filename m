From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.aiosqlite: 0.18.0 -> 0.19.0
Date: Thu, 27 Apr 2023 21:54:05 +0000
Message-ID: <228605.patch.cf90064c7f11@nixpkgs.nixlore.dev>
In-Reply-To: <228605@nixpkgs.nixlore.dev>
References: <228605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228605/commits/cf90064c7f1113ddc6432f1e665c8991f958138d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/omnilib/aiosqlite/compare/refs/tags/v0.18.0...v0.19.0

Changelog: https://github.com/omnilib/aiosqlite/blob/v0.19.0/CHANGELOG.md
---
 pkgs/development/python-modules/aiosqlite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosqlite/default.nix b/pkgs/development/python-modules/aiosqlite/default.nix
index 02f0a425858d..6e9ffec337a5 100644
--- a/pkgs/development/python-modules/aiosqlite/default.nix
+++ b/pkgs/development/python-modules/aiosqlite/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "aiosqlite";
-  version = "0.18.0";
+  version = "0.19.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "omnilib";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-yPGSKqjOz1EY5/V0oKz2EiZ90q2O4TINoXdxHuB7Gqk=";
+    hash = "sha256-dm7uqG59FP40hcQt+R7qfQiD8P42AYZ2WcH1RoEC5wQ=";
   };
 
   nativeBuildInputs = [

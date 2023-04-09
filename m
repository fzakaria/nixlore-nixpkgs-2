From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/64] python310Packages.rapidfuzz: 2.14.0 -> 2.15.0
Date: Sun, 09 Apr 2023 21:35:58 +0000
Message-ID: <225505.patch.1c9a7cc6d68f@nixpkgs.nixlore.dev>
In-Reply-To: <225505@nixpkgs.nixlore.dev>
References: <225505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225505/commits/1c9a7cc6d68fc8fa878764ba4e36191f4cabe52e
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/maxbachmann/RapidFuzz/compare/refs/tags/v2.14.0...v2.15.0

Changelog: https://github.com/maxbachmann/RapidFuzz/blob/refs/tags/v2.15.0/CHANGELOG.rst
---
 pkgs/development/python-modules/rapidfuzz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
index 5d226835b79f..dc12f9cffe82 100644
--- a/pkgs/development/python-modules/rapidfuzz/default.nix
+++ b/pkgs/development/python-modules/rapidfuzz/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "rapidfuzz";
-  version = "2.14.0";
+  version = "2.15.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "maxbachmann";
     repo = "RapidFuzz";
     rev = "refs/tags/v${version}";
-    hash = "sha256-qZfVr1V7YBuMoFiMwRoEVosof6kCSiIb944gXzPn4P0=";
+    hash = "sha256-GUwWyOgC8C4GhTcZvd9ccJEsRTkaS0i6rRYU286E7GI=";
   };
 
   nativeBuildInputs = [

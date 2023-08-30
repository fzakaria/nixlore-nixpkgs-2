From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python311Packages.zeroconf: 0.86.0 -> 0.87.0
Date: Wed, 30 Aug 2023 13:21:51 +0000
Message-ID: <252345.patch.68649b7e9909@nixpkgs.nixlore.dev>
In-Reply-To: <252345@nixpkgs.nixlore.dev>
References: <252345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252345/commits/68649b7e99092bea5eca207d771bdad0e832a96c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jstasiak/python-zeroconf/compare/refs/tags/0.86.0...0.87.0

Changelog: https://github.com/python-zeroconf/python-zeroconf/releases/tag/0.87.0
---
 pkgs/development/python-modules/zeroconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index 66a10d59b2097..1f76cc9096a37 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "zeroconf";
-  version = "0.86.0";
+  version = "0.87.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "jstasiak";
     repo = "python-zeroconf";
     rev = "refs/tags/${version}";
-    hash = "sha256-fzrQbJEJKSGi++UIBp8vuFDmvDwfCBKjk44lxwzfpqs=";
+    hash = "sha256-d/MJJ217lGiGPAzGo0pLPgmTGa9PYpb/5U7WmVbTy8o=";
   };
 
   nativeBuildInputs = [

From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.dvc-data: 2.11.0 -> 2.12.0
Date: Mon, 07 Aug 2023 06:21:40 +0000
Message-ID: <247667.patch.7e231b8c801d@nixpkgs.nixlore.dev>
In-Reply-To: <247667@nixpkgs.nixlore.dev>
References: <247667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247667/commits/7e231b8c801d28f015ed08906a67d3a83a6f3a1e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iterative/dvc-data/compare/refs/tags/2.11.0...2.12.0

Changelog: https://github.com/iterative/dvc-data/releases/tag/2.12.0
---
 pkgs/development/python-modules/dvc-data/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-data/default.nix b/pkgs/development/python-modules/dvc-data/default.nix
index 3cb159e65e23..d27cf12b46b5 100644
--- a/pkgs/development/python-modules/dvc-data/default.nix
+++ b/pkgs/development/python-modules/dvc-data/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "dvc-data";
-  version = "2.11.0";
+  version = "2.12.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "iterative";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-Nqxaw5gGlKZCwTquNY/6z4b8l762mnrhHyvrteVzdHE=";
+    hash = "sha256-sA5FC/c1zrhjATuYIX1Kd9KHM2mh75s8pS/cG2hTDR0=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;

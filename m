From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.scmrepo: 0.1.5 -> 0.1.6
Date: Fri, 06 Jan 2023 19:59:35 +0000
Message-ID: <209365.patch.c7ce5dbe1579@nixpkgs.nixlore.dev>
In-Reply-To: <209365@nixpkgs.nixlore.dev>
References: <209365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209365/commits/c7ce5dbe157969321c0533c506dcd3bf098bc953
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iterative/scmrepo/compare/refs/tags/0.1.5...0.1.6

Changelog: https://github.com/iterative/scmrepo/releases/tag/0.1.6
---
 pkgs/development/python-modules/scmrepo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scmrepo/default.nix b/pkgs/development/python-modules/scmrepo/default.nix
index 38f76b962a97..f40f0f5b6f36 100644
--- a/pkgs/development/python-modules/scmrepo/default.nix
+++ b/pkgs/development/python-modules/scmrepo/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "scmrepo";
-  version = "0.1.5";
+  version = "0.1.6";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "iterative";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-CYKyaDROKILgHcS/26ipWLKHqxUnhUm6bti5SxphLdo=";
+    hash = "sha256-qSD8FsaJ0wZ8h0mO6qge3Q5fKIbMrONvJraprKVoNDE=";
   };
 
   postPatch = ''

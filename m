From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/69] python310Packages.sphinx-design: switch format from flit to pyproject
Date: Mon, 28 Aug 2023 02:20:53 +0000
Message-ID: <251880.patch.d09d0f5ad60d@nixpkgs.nixlore.dev>
In-Reply-To: <251880@nixpkgs.nixlore.dev>
References: <251880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251880/commits/d09d0f5ad60d5444a2a985431ccd8f2ddcbf7b5f
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-design/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-design/default.nix b/pkgs/development/python-modules/sphinx-design/default.nix
index 4e585353687b8..224c9ff074e35 100644
--- a/pkgs/development/python-modules/sphinx-design/default.nix
+++ b/pkgs/development/python-modules/sphinx-design/default.nix
@@ -9,8 +9,7 @@
 buildPythonPackage rec {
   pname = "sphinx-design";
   version = "0.5.0";
-
-  format = "flit";
+  format = "pyproject";
 
   disabled = pythonOlder "3.8";
 

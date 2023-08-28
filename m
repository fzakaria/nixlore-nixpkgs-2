From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/69] python310Packages.sphinx-external-toc: switch format from flit to pyproject
Date: Mon, 28 Aug 2023 02:20:54 +0000
Message-ID: <251880.patch.e666b509ed54@nixpkgs.nixlore.dev>
In-Reply-To: <251880@nixpkgs.nixlore.dev>
References: <251880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251880/commits/e666b509ed5446d34490a3005d87d7af111ce8ca
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/sphinx-external-toc/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-external-toc/default.nix b/pkgs/development/python-modules/sphinx-external-toc/default.nix
index cc0163ba3d6eb..87b62dea80596 100644
--- a/pkgs/development/python-modules/sphinx-external-toc/default.nix
+++ b/pkgs/development/python-modules/sphinx-external-toc/default.nix
@@ -11,8 +11,7 @@
 buildPythonPackage rec {
   pname = "sphinx-external-toc";
   version = "0.3.1";
-
-  format = "flit";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 

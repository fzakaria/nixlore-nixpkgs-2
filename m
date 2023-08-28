From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/69] python310Packages.jupyter-book: switch format from flit to pyproject
Date: Mon, 28 Aug 2023 02:20:25 +0000
Message-ID: <251880.patch.50e5a4539a9e@nixpkgs.nixlore.dev>
In-Reply-To: <251880@nixpkgs.nixlore.dev>
References: <251880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251880/commits/50e5a4539a9e85c6170319d9e2dbf5ac218480b7
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyter-book/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-book/default.nix b/pkgs/development/python-modules/jupyter-book/default.nix
index 81b89e77a8bb4..50776a8e18448 100644
--- a/pkgs/development/python-modules/jupyter-book/default.nix
+++ b/pkgs/development/python-modules/jupyter-book/default.nix
@@ -27,8 +27,7 @@
 buildPythonPackage rec {
   pname = "jupyter-book";
   version = "0.15.1";
-
-  format = "flit";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 

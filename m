From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/69] python310Packages.myst-nb: switch format from flit to pyproject
Date: Mon, 28 Aug 2023 02:20:38 +0000
Message-ID: <251880.patch.07b1796a249c@nixpkgs.nixlore.dev>
In-Reply-To: <251880@nixpkgs.nixlore.dev>
References: <251880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251880/commits/07b1796a249ce42e4c5b8398ea6078a4f4934470
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/myst-nb/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/myst-nb/default.nix b/pkgs/development/python-modules/myst-nb/default.nix
index 6ede481fba85b..f29b894d82419 100644
--- a/pkgs/development/python-modules/myst-nb/default.nix
+++ b/pkgs/development/python-modules/myst-nb/default.nix
@@ -21,8 +21,7 @@
 buildPythonPackage rec {
   pname = "myst-nb";
   version = "0.17.2";
-
-  format = "flit";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 

From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.etebase: 0.31.1 -> 0.31.2
Date: Thu, 04 Mar 2021 07:50:52 +0000
Message-ID: <115049.patch.65671395da07@nixpkgs.nixlore.dev>
In-Reply-To: <115049@nixpkgs.nixlore.dev>
References: <115049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115049/commits/65671395da07d5d6f7daaf69aa7a30d614c3a438
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/etesync/etebase-py/releases/tag/v0.31.2

(Fixes crashes with Python 3.9.)
---
 pkgs/development/python-modules/etebase/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/etebase/default.nix b/pkgs/development/python-modules/etebase/default.nix
index 9151e2471c4e..14c93fc719f2 100644
--- a/pkgs/development/python-modules/etebase/default.nix
+++ b/pkgs/development/python-modules/etebase/default.nix
@@ -13,19 +13,19 @@
 
 buildPythonPackage rec {
   pname = "etebase";
-  version = "0.31.1";
+  version = "0.31.2";
 
   src = fetchFromGitHub {
     owner = "etesync";
     repo = "etebase-py";
     rev = "v${version}";
-    sha256 = "163iw64l8lwawf84qswcjsq9p8qddv9ysjrr3dzqpqxb2yb0sy39";
+    hash = "sha256-enGmfXW8eV6FgdHfJqXr1orAsGbxDz9xUY6T706sf5U=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     name = "${pname}-${version}";
-    sha256 = "0w8ypl6kj1mf6ahbdiwbd4jw6ldxdaig47zwk91jjsww5lbyx4lf";
+    hash = "sha256-4eJvFf6aY+DYkrYgam5Ok9941PX4uQOmtRznEY0+1TE=";
   };
 
   format = "pyproject";

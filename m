From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.django-markup: 1.7 -> 1.7.2
Date: Wed, 03 May 2023 14:22:09 +0000
Message-ID: <229682.patch.61a547260ea5@nixpkgs.nixlore.dev>
In-Reply-To: <229682@nixpkgs.nixlore.dev>
References: <229682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229682/commits/61a547260ea51c5ffced37ecb4419c6a194ffb6b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bartTC/django-markup/blob/v1.7.2/CHANGELOG.rst
---
 pkgs/development/python-modules/django-markup/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-markup/default.nix b/pkgs/development/python-modules/django-markup/default.nix
index b2ef5eff47a7..e373fa30a526 100644
--- a/pkgs/development/python-modules/django-markup/default.nix
+++ b/pkgs/development/python-modules/django-markup/default.nix
@@ -19,18 +19,18 @@
 
 buildPythonPackage rec {
   pname = "django-markup";
-  version = "1.7";
+  version = "1.7.2";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "bartTC";
     repo = "django-markup";
     rev = "refs/tags/v${version}";
-    hash = "sha256-P36DYOcjYAvzhSLe5CwzRaIm/KzrpUh0YZjzcwnSBG8=";
+    hash = "sha256-NvGlvrXOwDrwHhbFHrWf7Kz9sEzTTyq84/Z6jjRNy8Q=";
   };
 
   postPatch = ''
-    sed -i "/--cov/d" setup.cfg
+    sed -i "/--cov/d" pyproject.toml
   '';
 
   buildInputs = [

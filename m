From: "Ryan Rix" <ryan@whatthefuck.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] whitespace
Date: Fri, 24 Jun 2022 23:39:36 +0000
Message-ID: <178901.patch.24d624f6feb9@nixpkgs.nixlore.dev>
In-Reply-To: <178901@nixpkgs.nixlore.dev>
References: <178901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901/commits/24d624f6feb98db9bd5845a70dc28e214291543f
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/vpype/default.nix   | 2 +-
 pkgs/applications/graphics/vsketch/default.nix | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/graphics/vpype/default.nix b/pkgs/applications/graphics/vpype/default.nix
index 8d1111a2bb3b..52c123302b30 100644
--- a/pkgs/applications/graphics/vpype/default.nix
+++ b/pkgs/applications/graphics/vpype/default.nix
@@ -43,7 +43,7 @@ buildPythonPackage rec {
     cachetools click multiprocess numpy pnoise shapely scipy setuptools
     svgelements svgwrite tomli asteval
 
-    matplotlib glcontext moderngl pillow pyside2 
+    matplotlib glcontext moderngl pillow pyside2
 
     poetry-core
   ];
diff --git a/pkgs/applications/graphics/vsketch/default.nix b/pkgs/applications/graphics/vsketch/default.nix
index 479e7c72486a..1baa86b51e7e 100644
--- a/pkgs/applications/graphics/vsketch/default.nix
+++ b/pkgs/applications/graphics/vsketch/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "abey79";
     repo = "vsketch";
     rev = "0d937c851ac528bf182d0b71eb42ead525848c60";
-    sha256 = "sha256-J04/yRAIMuCt6z+FT+bkV+h8sz7igg/mMyVsMOEMJhE="; 
+    sha256 = "sha256-J04/yRAIMuCt6z+FT+bkV+h8sz7igg/mMyVsMOEMJhE=";
   };
 
   format = "pyproject";
@@ -35,8 +35,8 @@ buildPythonPackage rec {
   nativeBuildInputs = [ qt5.wrapQtAppsHook ];
   propagatedBuildInputs = [
     vpype pnoise qasync watchfiles
-    shapely numpy pyside2 
-    colorama cookiecutter matplotlib multiprocess 
+    shapely numpy pyside2
+    colorama cookiecutter matplotlib multiprocess
 
     poetry-core
   ];

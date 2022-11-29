From: "Philippe Schaaf" <philippe.schaaf@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] fix trailing whitespaces
Date: Tue, 29 Nov 2022 12:49:11 +0000
Message-ID: <203592.patch.b9f7b3a61816@nixpkgs.nixlore.dev>
In-Reply-To: <203592@nixpkgs.nixlore.dev>
References: <203592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203592/commits/b9f7b3a61816df57db23187fb86d486ea523e699
X-GitHub-Login: snpschaaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Philippe Schaaf <philippe.schaaf@secunet.com>
---
 .../python-modules/hatch-requirements-txt/default.nix         | 4 ++--
 pkgs/development/python-modules/mkdocs-material/default.nix   | 2 +-
 .../mkdocs-material/mkdocs-material-extensions.nix            | 4 ++--
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/hatch-requirements-txt/default.nix b/pkgs/development/python-modules/hatch-requirements-txt/default.nix
index 22d6c0e56692..bae6c6d232c6 100644
--- a/pkgs/development/python-modules/hatch-requirements-txt/default.nix
+++ b/pkgs/development/python-modules/hatch-requirements-txt/default.nix
@@ -4,10 +4,10 @@
 , hatchling
 }:
 
-let 
+let
   pname = "hatch-requirements-txt";
   version = "0.2.0";
-in 
+in
 buildPythonPackage {
   inherit pname version;
   format = "pyproject";
diff --git a/pkgs/development/python-modules/mkdocs-material/default.nix b/pkgs/development/python-modules/mkdocs-material/default.nix
index f668d33a0a10..37d1c52050fc 100644
--- a/pkgs/development/python-modules/mkdocs-material/default.nix
+++ b/pkgs/development/python-modules/mkdocs-material/default.nix
@@ -15,7 +15,7 @@
 , requests
 }:
 
-let 
+let
   pname = "mkdocs-material";
   version = "8.5.10";
 in
diff --git a/pkgs/development/python-modules/mkdocs-material/mkdocs-material-extensions.nix b/pkgs/development/python-modules/mkdocs-material/mkdocs-material-extensions.nix
index 494de43e9b8c..1cb7a286d778 100644
--- a/pkgs/development/python-modules/mkdocs-material/mkdocs-material-extensions.nix
+++ b/pkgs/development/python-modules/mkdocs-material/mkdocs-material-extensions.nix
@@ -4,10 +4,10 @@
 , hatchling
 }:
 
-let 
+let
   pname = "mkdocs-material-extensions";
   version = "1.1.1";
-in 
+in
 buildPythonPackage {
   inherit pname version;
   format = "pyproject";

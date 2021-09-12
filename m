From: "David Reaver" <johndreaver@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Add pythonImportsCheck to lineedit, rchitect, and radian
Date: Sun, 12 Sep 2021 18:22:20 +0000
Message-ID: <137555.patch.184a747f2f45@nixpkgs.nixlore.dev>
In-Reply-To: <137555@nixpkgs.nixlore.dev>
References: <137555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137555/commits/184a747f2f45ca15d05bc755a5547834868b80a1
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lineedit/default.nix | 2 ++
 pkgs/development/python-modules/radian/default.nix   | 2 ++
 pkgs/development/python-modules/rchitect/default.nix | 2 ++
 3 files changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/lineedit/default.nix b/pkgs/development/python-modules/lineedit/default.nix
index 70b2fd1c97f4..dec54dda2f4a 100644
--- a/pkgs/development/python-modules/lineedit/default.nix
+++ b/pkgs/development/python-modules/lineedit/default.nix
@@ -24,6 +24,8 @@ buildPythonPackage rec {
     wcwidth
   ];
 
+  pythonImportsCheck = [ "lineedit" ];
+
   meta = with lib; {
     description = "A readline library based on prompt_toolkit which supports multiple modes.";
     homepage = "https://github.com/randy3k/lineedit";
diff --git a/pkgs/development/python-modules/radian/default.nix b/pkgs/development/python-modules/radian/default.nix
index 855e91e8c24a..29465b132c06 100644
--- a/pkgs/development/python-modules/radian/default.nix
+++ b/pkgs/development/python-modules/radian/default.nix
@@ -31,6 +31,8 @@ buildPythonPackage rec {
     six
   ];
 
+  pythonImportsCheck = [ "radian" ];
+
   meta = with lib; {
     description = "A 21 century R console.";
     homepage = "https://github.com/randy3k/radian";
diff --git a/pkgs/development/python-modules/rchitect/default.nix b/pkgs/development/python-modules/rchitect/default.nix
index d370a1718e3e..655da5966b92 100644
--- a/pkgs/development/python-modules/rchitect/default.nix
+++ b/pkgs/development/python-modules/rchitect/default.nix
@@ -31,6 +31,8 @@ buildPythonPackage rec {
     backports-shutil-which
   ];
 
+  pythonImportsCheck = [ "rchitect" ];
+
   meta = with lib; {
     description = "Interoperate R with Python";
     homepage = "https://github.com/randy3k/rchitect";

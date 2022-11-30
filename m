From: "David Reaver" <johndreaver@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] Add pythonImportsCheck to lineedit, rchitect, and radian
Date: Wed, 30 Nov 2022 08:36:17 +0000
Message-ID: <203725.patch.d83609f89b9a@nixpkgs.nixlore.dev>
In-Reply-To: <203725@nixpkgs.nixlore.dev>
References: <203725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203725/commits/d83609f89b9aceba87025f4606978117b76a38be
X-GitHub-Login: TTTPOB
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

From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.ptpython: does not depend on docopt
Date: Sun, 28 Feb 2021 11:05:51 +0000
Message-ID: <114639.patch.0abb664e9b3b@nixpkgs.nixlore.dev>
In-Reply-To: <114639@nixpkgs.nixlore.dev>
References: <114639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114639/commits/0abb664e9b3b39acf58512e0863aec2a2b4dc8a5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ptpython/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/ptpython/default.nix b/pkgs/development/python-modules/ptpython/default.nix
index 677e71ac4558..51ad2e85ff2e 100644
--- a/pkgs/development/python-modules/ptpython/default.nix
+++ b/pkgs/development/python-modules/ptpython/default.nix
@@ -1,7 +1,6 @@
 { lib, buildPythonPackage, pythonOlder, fetchPypi
 , appdirs
 , black
-, docopt
 , importlib-metadata
 , isPy3k
 , jedi
@@ -22,7 +21,6 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     appdirs
     black # yes, this is in install_requires
-    docopt
     jedi
     prompt_toolkit
     pygments

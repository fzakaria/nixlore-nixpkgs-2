From: "tpob" <tpob@tpob.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] remove unnecessary dependency
Date: Wed, 30 Nov 2022 08:36:21 +0000
Message-ID: <203725.patch.02bdcaf86424@nixpkgs.nixlore.dev>
In-Reply-To: <203725@nixpkgs.nixlore.dev>
References: <203725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203725/commits/02bdcaf8642474aa47c84651e8831003a86a727b
X-GitHub-Login: TTTPOB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/radian/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/radian/default.nix b/pkgs/development/python-modules/radian/default.nix
index a072d4ec32a3..5542ac1390ad 100644
--- a/pkgs/development/python-modules/radian/default.nix
+++ b/pkgs/development/python-modules/radian/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, coverage
 , lineedit
 , pexpect
 , ptyprocess
@@ -30,7 +29,6 @@ buildPythonPackage rec {
 
   checkInputs = [
     pytestCheckHook
-    coverage
     pyte
     pexpect
     ptyprocess

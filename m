From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.isort: remove windows only dependency
Date: Wed, 01 Jun 2022 16:44:13 +0000
Message-ID: <175777.patch.e82ebb53e915@nixpkgs.nixlore.dev>
In-Reply-To: <175777@nixpkgs.nixlore.dev>
References: <175777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175777/commits/e82ebb53e91577c12bbbadce8e9514102abd86c8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/isort/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/isort/default.nix b/pkgs/development/python-modules/isort/default.nix
index d21f79b6ba9b..809529084bea 100644
--- a/pkgs/development/python-modules/isort/default.nix
+++ b/pkgs/development/python-modules/isort/default.nix
@@ -1,5 +1,4 @@
 { lib, buildPythonPackage, fetchFromGitHub
-, colorama
 , hypothesis
 , poetry-core
 , pylama
@@ -23,7 +22,6 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [
-    colorama
     hypothesis
     pylama
     pytestCheckHook

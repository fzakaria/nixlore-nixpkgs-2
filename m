From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python27Packages.cryptography: remove backport ipaddress
Date: Mon, 30 May 2022 04:24:15 +0000
Message-ID: <175417.patch.5aaa1acb54ed@nixpkgs.nixlore.dev>
In-Reply-To: <175417@nixpkgs.nixlore.dev>
References: <175417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175417/commits/5aaa1acb54ed2a594a6ede4c7e1f76a056c61842
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python2-modules/cryptography/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python2-modules/cryptography/default.nix b/pkgs/development/python2-modules/cryptography/default.nix
index 0b4e2ae394cd..cfdb9c53796b 100644
--- a/pkgs/development/python2-modules/cryptography/default.nix
+++ b/pkgs/development/python2-modules/cryptography/default.nix
@@ -4,7 +4,6 @@
 , buildPythonPackage
 , fetchPypi
 , isPy27
-, ipaddress
 , openssl
 , darwin
 , packaging
@@ -47,7 +46,6 @@ buildPythonPackage rec {
   ] ++ lib.optionals (!isPyPy) [
     cffi
   ] ++ lib.optionals isPy27 [
-    ipaddress
     enum34
   ];
 

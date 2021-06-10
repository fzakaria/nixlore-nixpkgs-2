From: "Victor Freire" <victor@freire.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove unused
Date: Thu, 10 Jun 2021 01:22:52 +0000
Message-ID: <126432.patch.bd136be3b5e8@nixpkgs.nixlore.dev>
In-Reply-To: <126432@nixpkgs.nixlore.dev>
References: <126432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126432/commits/bd136be3b5e8b6a3743db208becbe5d18281a785
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlfluff/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sqlfluff/default.nix b/pkgs/development/python-modules/sqlfluff/default.nix
index fcf060881e21..5d5ef76773ed 100644
--- a/pkgs/development/python-modules/sqlfluff/default.nix
+++ b/pkgs/development/python-modules/sqlfluff/default.nix
@@ -1,5 +1,4 @@
-{ stdenv
-, appdirs
+{ appdirs
 , buildPythonPackage
 , cached-property
 , click
@@ -12,7 +11,6 @@
 , oyaml
 , pathspec
 , pytest
-, pythonOlder
 , tblib
 , typing-extensions
 }:

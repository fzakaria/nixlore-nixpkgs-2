From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.mdformat-beautysh: remove wheel
Date: Wed, 23 Aug 2023 06:57:49 +0000
Message-ID: <250913.patch.557a8f18ce33@nixpkgs.nixlore.dev>
In-Reply-To: <250913@nixpkgs.nixlore.dev>
References: <250913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250913/commits/557a8f18ce3366c4419da3f22c1482e862c3d0dd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mdformat-beautysh/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/mdformat-beautysh/default.nix b/pkgs/development/python-modules/mdformat-beautysh/default.nix
index 547d289f6f95a..a117fea936eb4 100644
--- a/pkgs/development/python-modules/mdformat-beautysh/default.nix
+++ b/pkgs/development/python-modules/mdformat-beautysh/default.nix
@@ -8,7 +8,6 @@
 , poetry-core
 , pytestCheckHook
 , pythonOlder
-, wheel
 }:
 
 buildPythonPackage rec {
@@ -27,7 +26,6 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     poetry-core
-    wheel
   ];
 
   buildInputs = [

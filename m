From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.dirty-equals: 0.6.0 -> 0.7.0
Date: Mon, 04 Sep 2023 21:23:17 +0000
Message-ID: <253321.patch.4b7c95337352@nixpkgs.nixlore.dev>
In-Reply-To: <253321@nixpkgs.nixlore.dev>
References: <253321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253321/commits/4b7c95337352905e37666e7faf4f869ca3e01dd9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/samuelcolvin/dirty-equals/compare/refs/tags/v0.6.0...v0.7.0

Changelog: https://github.com/samuelcolvin/dirty-equals/releases/tag/v0.7.0
---
 pkgs/development/python-modules/dirty-equals/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dirty-equals/default.nix b/pkgs/development/python-modules/dirty-equals/default.nix
index a7195fcee1669..5d0c94686926c 100644
--- a/pkgs/development/python-modules/dirty-equals/default.nix
+++ b/pkgs/development/python-modules/dirty-equals/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "dirty-equals";
-  version = "0.6.0";
+  version = "0.7.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "samuelcolvin";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-j+EqsKVRG2DDka1G3Px8ExYZt8QkqHkhojRnAHObdR4=";
+    hash = "sha256-ShbkPGj1whOQ11bFLUSTfvVEVlvc3JUzRDICbBohgMM=";
   };
 
   nativeBuildInputs = [

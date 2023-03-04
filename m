From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.nibe: 2.0.0 -> 2.1.1
Date: Sat, 04 Mar 2023 23:40:14 +0000
Message-ID: <219597.patch.c1f4a921d08b@nixpkgs.nixlore.dev>
In-Reply-To: <219597@nixpkgs.nixlore.dev>
References: <219597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219597/commits/c1f4a921d08b261649e4541b0b1c10ebdb4b3b59
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yozik04/nibe/compare/refs/tags/2.0.0...2.1.1

Changelog: https://github.com/yozik04/nibe/releases/tag/2.1.1
---
 pkgs/development/python-modules/nibe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nibe/default.nix b/pkgs/development/python-modules/nibe/default.nix
index ee51cdd7cd50..3c61191ae5a0 100644
--- a/pkgs/development/python-modules/nibe/default.nix
+++ b/pkgs/development/python-modules/nibe/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "nibe";
-  version = "2.0.0";
+  version = "2.1.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "yozik04";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-e5rKtVFSlB4sFBrBHKrZmHq/sJEL9VZejSpUgeCwCzw=";
+    hash = "sha256-+u3T0t4HnM1nixq+/anAA/v7VigaqLMaEhAwiWCRWDs=";
   };
 
   nativeBuildInputs = [

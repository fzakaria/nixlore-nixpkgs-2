From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.caio: 0.9.12 -> 0.9.13
Date: Sat, 19 Aug 2023 08:19:29 +0000
Message-ID: <250140.patch.756b37923539@nixpkgs.nixlore.dev>
In-Reply-To: <250140@nixpkgs.nixlore.dev>
References: <250140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250140/commits/756b379235399cd9cc5457b2543040571752817f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mosquito/caio/compare/refs/tags/0.9.12...0.9.13

Changelog: https://github.com/mosquito/caio/releases/tag/0.9.13
---
 pkgs/development/python-modules/caio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/caio/default.nix b/pkgs/development/python-modules/caio/default.nix
index b34bebb57e82..ee1bdc8dc62f 100644
--- a/pkgs/development/python-modules/caio/default.nix
+++ b/pkgs/development/python-modules/caio/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "caio";
-  version = "0.9.12";
+  version = "0.9.13";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "mosquito";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-uMq/3yWP9OwaVxixGAFCLMsDPoJhmIuG0I7hO7AnIOk=";
+    hash = "sha256-Q87NuL6yZ5uKImQqqdKTMWNyfUOb4NaZDEvNdqZbHDk=";
   };
 
   nativeCheckInputs = [

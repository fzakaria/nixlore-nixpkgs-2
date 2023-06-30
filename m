From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.elementpath: 4.1.3 -> 4.1.4
Date: Fri, 30 Jun 2023 07:42:21 +0000
Message-ID: <240677.patch.55c457557a6a@nixpkgs.nixlore.dev>
In-Reply-To: <240677@nixpkgs.nixlore.dev>
References: <240677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240677/commits/55c457557a6a29bf6074f24a66a3c35be810b26b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sissaschool/elementpath/compare/refs/tags/v4.1.3...v4.1.4

Changelog: https://github.com/sissaschool/elementpath/blob/v4.1.4/CHANGELOG.rst
---
 pkgs/development/python-modules/elementpath/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/elementpath/default.nix b/pkgs/development/python-modules/elementpath/default.nix
index e7a2ecb2e2a5..827ee3421bc7 100644
--- a/pkgs/development/python-modules/elementpath/default.nix
+++ b/pkgs/development/python-modules/elementpath/default.nix
@@ -6,7 +6,7 @@
 
 buildPythonPackage rec {
   pname = "elementpath";
-  version = "4.1.3";
+  version = "4.1.4";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -15,7 +15,7 @@ buildPythonPackage rec {
     owner = "sissaschool";
     repo = "elementpath";
     rev = "refs/tags/v${version}";
-    hash = "sha256-AkFDAmJX3wyRHHHCNFX/VqAqhNTjaYVoJDTRrFZ71H0=";
+    hash = "sha256-cU22JdrCTvg8cF1LK9dYfOTztp3qoXV9VK6aMpbKFHc=";
   };
 
   # avoid circular dependency with xmlschema which directly depends on this

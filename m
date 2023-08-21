From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.pyflume: 0.7.2 -> 0.8.3
Date: Mon, 21 Aug 2023 18:25:15 +0000
Message-ID: <250590.patch.6796c1a8d862@nixpkgs.nixlore.dev>
In-Reply-To: <250590@nixpkgs.nixlore.dev>
References: <250590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250590/commits/6796c1a8d862d185817f92c7352c822d012c616a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyflume/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyflume/default.nix b/pkgs/development/python-modules/pyflume/default.nix
index fc0ef714ce99a..4a49c8160a252 100644
--- a/pkgs/development/python-modules/pyflume/default.nix
+++ b/pkgs/development/python-modules/pyflume/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "pyflume";
-  version = "0.7.2";
+  version = "0.8.3";
   format = "setuptools";
 
   disabled = pythonOlder "3.10";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "ChrisMandich";
     repo = "PyFlume";
     rev = "refs/tags/v${version}";
-    hash = "sha256-wmaOOM8y7LthEgf3Uyv1N4ODviPGSlIQejC01IlhaJw=";
+    hash = "sha256-RtzbAXjMtvKc8vnZIxIJnc6CS+BrYcQgdy5bVaJumg0=";
   };
 
   propagatedBuildInputs = [

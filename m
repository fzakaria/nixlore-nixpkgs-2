From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.flux-led: 0.28.34 -> 0.28.35
Date: Sun, 22 Jan 2023 20:21:59 +0000
Message-ID: <212168.patch.557679ed84e5@nixpkgs.nixlore.dev>
In-Reply-To: <212168@nixpkgs.nixlore.dev>
References: <212168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212168/commits/557679ed84e59932fb89c20f431d27acead811cb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Danielhiversen/flux_led/releases/tag/0.28.35
---
 pkgs/development/python-modules/flux-led/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flux-led/default.nix b/pkgs/development/python-modules/flux-led/default.nix
index 21d1a51f8c41..29a077a0bc6e 100644
--- a/pkgs/development/python-modules/flux-led/default.nix
+++ b/pkgs/development/python-modules/flux-led/default.nix
@@ -1,4 +1,5 @@
 { lib
+, async-timeout
 , buildPythonPackage
 , fetchFromGitHub
 , webcolors
@@ -8,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "flux-led";
-  version = "0.28.34";
+  version = "0.28.35";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -17,10 +18,11 @@ buildPythonPackage rec {
     owner = "Danielhiversen";
     repo = "flux_led";
     rev = "refs/tags/${version}";
-    hash = "sha256-bIL9ivjCLKeTLK3n0ytgGkXQggsuDiMCY7kAtE81qfY=";
+    hash = "sha256-+MbcI/gcoQOpfL77AyA0rZBP5OgP87gSDt4e5pjriqY=";
   };
 
   propagatedBuildInputs = [
+    async-timeout
     webcolors
   ];
 

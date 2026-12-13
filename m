From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pipdeptree: 4.2.18 -> 4.2.20
Date: Sun, 13 Dec 2026 00:48:32 +0000
Message-ID: <601617.patch.a915e9417604@nixpkgs.nixlore.dev>
In-Reply-To: <601617@nixpkgs.nixlore.dev>
References: <601617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601617/commits/a915e94176040c31794d6bcebed36a3cc290cbff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tox-dev/pipdeptree/compare/4.2.18...4.2.20

Changelog: https://github.com/tox-dev/pipdeptree/blob/refs/tags/4.2.20/docs/changelog.rst
(cherry picked from commit e956b4315c1480482fe4a65095d55cdef00b533b)
---
 pkgs/development/python-modules/pipdeptree/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pipdeptree/default.nix b/pkgs/development/python-modules/pipdeptree/default.nix
index 6482fb248284..66da2a9e57ee 100644
--- a/pkgs/development/python-modules/pipdeptree/default.nix
+++ b/pkgs/development/python-modules/pipdeptree/default.nix
@@ -26,19 +26,19 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "pipdeptree";
-  version = "4.2.18";
+  version = "4.2.20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tox-dev";
     repo = "pipdeptree";
     tag = finalAttrs.version;
-    hash = "sha256-0q1Qr6glfLrWNMCLTA9hn6vMSKDzcnKSKkRUaWqC7Yg=";
+    hash = "sha256-5mdOv+0Q7mWG2vEDRbvASEisFJludgtff9goUjOleS0=";
   };
 
   cargoDeps = rustPackages.rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-nujj5j3hNf9B1w4w4iRWVR1D7PFOmRUIJKxHLGZeaH4=";
+    hash = "sha256-IRVGJY61HXQDrnMOb9YBzUSnUuoBUyrWXScSAzpgKxk=";
   };
 
   postPatch = ''

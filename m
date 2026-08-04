From: "Kai" <nankeen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyinfra: 3.9.2 -> 3.10.0
Date: Tue, 04 Aug 2026 23:50:35 +0000
Message-ID: <549338.patch.2ab733d8bfaf@nixpkgs.nixlore.dev>
In-Reply-To: <549338@nixpkgs.nixlore.dev>
References: <549338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549338/commits/2ab733d8bfafe92aa07daa9636ebadcada82610b
X-GitHub-Login: nankeen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260804235035.v1ctc2twjc3XTQ70OqxUrLf7Vw_gJslMczXS71yHuGY@z>

---
 pkgs/development/python-modules/pyinfra/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyinfra/default.nix b/pkgs/development/python-modules/pyinfra/default.nix
index 0373af560e9f..b137457b1d05 100644
--- a/pkgs/development/python-modules/pyinfra/default.nix
+++ b/pkgs/development/python-modules/pyinfra/default.nix
@@ -21,7 +21,7 @@
 
   # tests
   freezegun,
-  pyinfra-testgen,
+  pyinfra-testing,
   pytest-testinfra,
   pytestCheckHook,
   versionCheckHook,
@@ -29,7 +29,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyinfra";
-  version = "3.9.2";
+  version = "3.10.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
     owner = "pyinfra-dev";
     repo = "pyinfra";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5qgPfBtPqysEtNCLFAgGAxlVK/CRH9VYmiC/98VWomI=";
+    hash = "sha256-b1z6ZHt/fbDplJXZMx3/Ao/I9f4KHJcG1hmnWCLJJwY=";
   };
 
   build-system = [
@@ -60,8 +60,8 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     freezegun
-    pyinfra-testgen
     pytest-testinfra
+    pyinfra-testing
     pytestCheckHook
     versionCheckHook
   ];

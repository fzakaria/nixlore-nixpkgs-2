From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cramjam: 2.14.0 -> 2.15.0
Date: Mon, 07 Dec 2026 23:48:51 +0000
Message-ID: <599011.patch.070c7b16831f@nixpkgs.nixlore.dev>
In-Reply-To: <599011@nixpkgs.nixlore.dev>
References: <599011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599011/commits/070c7b16831f7567616e9e1650290e923ef176ce
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/milesgranger/cramjam/compare/v2.14.0...v2.15.0

Changelog: https://github.com/milesgranger/cramjam/releases/tag/v2.15.0
---
 pkgs/development/python-modules/cramjam/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cramjam/default.nix b/pkgs/development/python-modules/cramjam/default.nix
index 67230b6a4821..6e082a243e8f 100644
--- a/pkgs/development/python-modules/cramjam/default.nix
+++ b/pkgs/development/python-modules/cramjam/default.nix
@@ -16,19 +16,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cramjam";
-  version = "2.14.0";
+  version = "2.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "milesgranger";
     repo = "cramjam";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7cxfMPiBSgh9CkjEA+FwTxWalvkdJZlRT5VMR7c5JXw=";
+    hash = "sha256-cs0Wueped/LQpg38uW+ixCnWUzNuEg93gvSORdo0z3E=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname src version;
-    hash = "sha256-PyeCpI3HiNF6wD20pE8mT/b6CSw6WF7R215FueinQBU=";
+    hash = "sha256-g3wSkyfFt6reKshPjJDELTVshPqLI64t1TMP92vXd3E=";
   };
 
   nativeBuildInputs = [

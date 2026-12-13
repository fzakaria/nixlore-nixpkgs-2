From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recomplauncher-unwrapped: 0.95.0-beta.1 -> 0.95.0-beta.2
Date: Sun, 13 Dec 2026 14:27:46 +0000
Message-ID: <601877.patch.ca9d9403a0ca@nixpkgs.nixlore.dev>
In-Reply-To: <601877@nixpkgs.nixlore.dev>
References: <601877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601877/commits/ca9d9403a0ca062a810dd352983493ae9ed6c2b1
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elripalda/RecompLauncher/releases/tag/v0.95.0-beta.2
https://github.com/elripalda/RecompLauncher/compare/v0.95.0-beta.1...v0.95.0-beta.2
---
 pkgs/by-name/re/recomplauncher-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/recomplauncher-unwrapped/package.nix b/pkgs/by-name/re/recomplauncher-unwrapped/package.nix
index 699701591611..f42c8aed8891 100644
--- a/pkgs/by-name/re/recomplauncher-unwrapped/package.nix
+++ b/pkgs/by-name/re/recomplauncher-unwrapped/package.nix
@@ -26,7 +26,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "recomplauncher-unwrapped";
-  version = "0.95.0-beta.1";
+  version = "0.95.0-beta.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "elripalda";
     repo = "RecompLauncher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cU2UXCqueEQeOqFIqby93A8uC6PiwTEPvZULd5juP0A=";
+    hash = "sha256-uwonN/6I5vUr0bnx5MwePFP2YO2uJbw8doBl8gJCXKI=";
   };
 
   patches = [
@@ -89,7 +89,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
-  cargoHash = "sha256-AaC9QeQBk8TEb5AphqNzrUKiCfDAiC0S/F1IFYGsMgA=";
+  cargoHash = "sha256-g0zDj8Y6FpTxsMlF5TAAeeHLTRin+LEmx4NlHJmV/E8=";
 
   # gamefiles test runs lsof on macOS
   nativeCheckInputs = [

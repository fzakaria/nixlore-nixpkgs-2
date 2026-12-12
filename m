From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuicr: 0.30.0 -> 0.31.0
Date: Sat, 12 Dec 2026 18:06:44 +0000
Message-ID: <601449.patch.3b7952e401f9@nixpkgs.nixlore.dev>
In-Reply-To: <601449@nixpkgs.nixlore.dev>
References: <601449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601449/commits/3b7952e401f91bad8adb61f48dfb178ac66fc2e4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/agavra/tuicr/compare/v0.30.0...v0.31.0

Changelog: https://github.com/agavra/tuicr/blob/v0.31.0/CHANGELOG.md
---
 pkgs/by-name/tu/tuicr/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tuicr/package.nix b/pkgs/by-name/tu/tuicr/package.nix
index 7d506d26f1e0..017e6c7da56f 100644
--- a/pkgs/by-name/tu/tuicr/package.nix
+++ b/pkgs/by-name/tu/tuicr/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  aws-lc,
   gitMinimal,
   versionCheckHook,
   libgit2,
@@ -13,7 +14,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tuicr";
-  version = "0.30.0";
+  version = "0.31.0";
 
   __structuredAttrs = true;
 
@@ -21,12 +22,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "agavra";
     repo = "tuicr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NmQGLpZrwaI0jEz6Nj7y7E5bLfM6cXVS2ASM+p3Iusw=";
+    hash = "sha256-zz5Zk9anj0OcHkb/HDcBR6kn2HtJxanz5iksJiRRke4=";
   };
 
-  cargoHash = "sha256-bAHBnC0AmlETp262/Wx9INBv9QX7WUw6c3tXQ3K8x5s=";
+  cargoHash = "sha256-iX3Tx+/HgkuVNfvs0jLLDw1SI7nNTyKhF8v2uRqocD4=";
 
   buildInputs = [
+    aws-lc
     libgit2
     oniguruma
   ];

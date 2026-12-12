From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mailcraft: 0.12.0 -> 0.17.1
Date: Sat, 12 Dec 2026 20:22:33 +0000
Message-ID: <601525.patch.ca438226fdd5@nixpkgs.nixlore.dev>
In-Reply-To: <601525@nixpkgs.nixlore.dev>
References: <601525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601525/commits/ca438226fdd5e01d8ec11770fba0069eaaf25c4f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mailcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mailcraft/package.nix b/pkgs/by-name/ma/mailcraft/package.nix
index ddb755e7606b..ea2366633cae 100644
--- a/pkgs/by-name/ma/mailcraft/package.nix
+++ b/pkgs/by-name/ma/mailcraft/package.nix
@@ -33,7 +33,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mailcraft";
-  version = "0.12.0";
+  version = "0.17.1";
 
   __structuredAttrs = true;
 
@@ -41,10 +41,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "UCS-Care-Group";
     repo = "mailcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iaG5B8NiTFTHt4OGOKNugweC55ctQoGFHukGmuVZkJ8=";
+    hash = "sha256-PIZQs+PaNnEcSjnCrU17/r3uU5wDMQayW/dBAqfSpI0=";
   };
 
-  cargoHash = "sha256-dUtr1uZJsXIlc2dnh6ZLHgku2w3v7IelAshP94uUsVs=";
+  cargoHash = "sha256-slKNznLACCQR4okVq8U29ckwb2KUVLqxFqM9/Zie+0c=";
 
   cargoBuildFlags = [
     "--package=mailcraft"

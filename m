From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprwhspr-rs: 0.3.34 -> 0.3.35
Date: Sun, 13 Dec 2026 07:54:49 +0000
Message-ID: <601735.patch.93936f2db2a1@nixpkgs.nixlore.dev>
In-Reply-To: <601735@nixpkgs.nixlore.dev>
References: <601735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601735/commits/93936f2db2a19c3de966a147c934698856ff92e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprwhspr-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprwhspr-rs/package.nix b/pkgs/by-name/hy/hyprwhspr-rs/package.nix
index 71d4ebe3e5b7..3add717854cb 100644
--- a/pkgs/by-name/hy/hyprwhspr-rs/package.nix
+++ b/pkgs/by-name/hy/hyprwhspr-rs/package.nix
@@ -17,16 +17,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hyprwhspr-rs";
-  version = "0.3.34";
+  version = "0.3.35";
 
   src = fetchFromGitHub {
     owner = "better-slop";
     repo = "hyprwhspr-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EYY7ojo4LBct6osLpzI1YY1Ad5RY3svX9MnPzEeHQcg=";
+    hash = "sha256-BlCVHu8YGYlH43RcriOmV31AhrN8v6DqmzbYi6wddaQ=";
   };
 
-  cargoHash = "sha256-pCtPeIuFrT1aqOHjgsCOM4nEbPPPU1a+Uj0igXRSquI=";
+  cargoHash = "sha256-9S3meDp1C+2qAN51sO6d5cRgdj1XiFD0GdHdYlhx5/4=";
 
   nativeBuildInputs = [
     pkg-config

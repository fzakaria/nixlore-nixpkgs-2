From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfr: 0.15.0 -> 0.15.1
Date: Sat, 12 Dec 2026 19:10:23 +0000
Message-ID: <601485.patch.d5ba98d0d2e4@nixpkgs.nixlore.dev>
In-Reply-To: <601485@nixpkgs.nixlore.dev>
References: <601485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601485/commits/d5ba98d0d2e40d7cf3e4bba1ef995730eb7f54b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xf/xfr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xf/xfr/package.nix b/pkgs/by-name/xf/xfr/package.nix
index 6e63d039d9c3..d582c81453f4 100644
--- a/pkgs/by-name/xf/xfr/package.nix
+++ b/pkgs/by-name/xf/xfr/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xfr";
-  version = "0.15.0";
+  version = "0.15.1";
 
   src = fetchFromGitHub {
     owner = "lance0";
     repo = "xfr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Is7hHLxRlyrkQORI7GpwWJzn5kLvg6Yq5eORvjBom30=";
+    hash = "sha256-UIojcqorffuPXRq1U3bczu9PsKZdnBhqybrYD7Lv+Yg=";
   };
 
-  cargoHash = "sha256-EwR6edfCa0BHEwFriyWP5z1dDa5OhcavZ1pc9Mwvvzw=";
+  cargoHash = "sha256-Kqu0eDag/QSSYrPLc2eRIlkvUGdxgn/oqFOUPmLmGps=";
 
   nativeBuildInputs = [
     installShellFiles

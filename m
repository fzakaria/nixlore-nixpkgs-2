From: "notohh" <github@notohh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gale: 1.23.2 -> 1.24.0
Date: Fri, 27 Nov 2026 18:47:27 +0000
Message-ID: <594305.patch.aae3c095aa42@nixpkgs.nixlore.dev>
In-Reply-To: <594305@nixpkgs.nixlore.dev>
References: <594305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594305/commits/aae3c095aa421b60a66659da1a2787bfcc9f757a
X-GitHub-Login: notohh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127184727.H1UScpLeKwxBu2V70JgUgSxthqGZg69lBoW2JoSzowI@z>

---
 pkgs/by-name/ga/gale/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gale/package.nix b/pkgs/by-name/ga/gale/package.nix
index c79f6a3fb01a..186691112770 100644
--- a/pkgs/by-name/ga/gale/package.nix
+++ b/pkgs/by-name/ga/gale/package.nix
@@ -40,13 +40,13 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gale";
-  version = "1.23.2";
+  version = "1.24.0";
 
   src = fetchFromGitHub {
     owner = "Kesomannen";
     repo = "gale";
     tag = finalAttrs.version;
-    hash = "sha256-+5dJglKw0aK2FuqqSYpRwo3eA/GA2ighLPTVN6pkTo0=";
+    hash = "sha256-fztXtWAJTEi2hQ3YdCW3/CIAF0WPLr3KZQW1J6zUjWw=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -72,7 +72,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  cargoHash = "sha256-F23Bpkk0ujh4dFzp9tCNEdn/c9rk9IdVt5ipxzMOw+c=";
+  cargoHash = "sha256-wSXCed5CK+GxxDIXmWcSwwFJesAKVJ550CNADkdjWcg=";
 
   checkFlags = [
     "--skip=config::bepinex::tests::check_from_string" # Fails a left == right check, even with left and right data being identical

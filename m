From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dua: 3.1.1 -> 3.2.0
Date: Mon, 14 Dec 2026 03:02:00 +0000
Message-ID: <602164.patch.65df2ad9c939@nixpkgs.nixlore.dev>
In-Reply-To: <602164@nixpkgs.nixlore.dev>
References: <602164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602164/commits/65df2ad9c93923d16dbc3d0fec272e43487f91f4
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Byron/dua-cli/compare/v3.1.1...v3.2.0
Changelog: https://github.com/Byron/dua-cli/blob/v3.2.0/CHANGELOG.md

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/du/dua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dua/package.nix b/pkgs/by-name/du/dua/package.nix
index 317c9e29196a..ac998433bec9 100644
--- a/pkgs/by-name/du/dua/package.nix
+++ b/pkgs/by-name/du/dua/package.nix
@@ -10,13 +10,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dua";
-  version = "3.1.1";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "Byron";
     repo = "dua-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g18Epj6X7t1sWsKhkvlZK0NPEFF3Ejwe2KCTdbEbEOE=";
+    hash = "sha256-6wa9wsHjpyHEJjrk5a4sHsIFqwGMk0lKE+d9JWMw2XM=";
     # Remove unicode file names which leads to different checksums on HFS+
     # vs. other filesystems because of unicode normalisation.
     postFetch = ''
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   };
 
-  cargoHash = "sha256-bYFkHeATs4OaHNR5sCOKEdiV3fIKezQRcVtbc5qPC3U=";
+  cargoHash = "sha256-X/ga/k1JL9J8pZw56c8W0DaOqj64qoULy0uEsBnWo5g=";
 
   checkFlags = [
     # Skip interactive tests

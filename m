From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpkmerge-cli: 0.30.1 -> 0.30.2
Date: Sun, 13 Dec 2026 09:10:30 +0000
Message-ID: <601754.patch.765646929e28@nixpkgs.nixlore.dev>
In-Reply-To: <601754@nixpkgs.nixlore.dev>
References: <601754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601754/commits/765646929e28aa8b29409575917dd9488764fbec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpkmerge-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vp/vpkmerge-cli/package.nix b/pkgs/by-name/vp/vpkmerge-cli/package.nix
index eec2166008b3..2708db133043 100644
--- a/pkgs/by-name/vp/vpkmerge-cli/package.nix
+++ b/pkgs/by-name/vp/vpkmerge-cli/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vpkmerge-cli";
-  version = "0.30.1";
+  version = "0.30.2";
 
   src = fetchFromGitHub {
     owner = "Slush97";
     repo = "vpkmerge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mPMSHBLE3BROnTUis7d+7v0tc2BpOx9nHOVGmjJXRx4=";
+    hash = "sha256-beyweRRI4V1lUlHubkj06xpoMC6XnDw0HZrRUcP+rP4=";
   };
 
-  cargoHash = "sha256-vq9DZJPa/nCR3RszyLWtylG73cDoIrB9jXFpb+6supw=";
+  cargoHash = "sha256-tRRjcnjUryPMGrsk7ZVaHf1oFqytM3JlLsu7eaexQTs=";
 
   buildAndTestSubdir = "vpkmerge-cli";
 

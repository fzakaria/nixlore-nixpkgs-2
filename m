From: "2gn" <101851090+2gn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/tools/misc/fls/default.nix
Date: Fri, 24 Mar 2023 09:37:44 +0000
Message-ID: <222870.patch.3ab21352f710@nixpkgs.nixlore.dev>
In-Reply-To: <222870@nixpkgs.nixlore.dev>
References: <222870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222870/commits/3ab21352f710656cd4cf4b99a5f5fac460f73bb8
X-GitHub-Login: 2gn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/tools/misc/fls/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/fls/default.nix b/pkgs/tools/misc/fls/default.nix
index 4b58f69aa06c..cbe82cf44364 100644
--- a/pkgs/tools/misc/fls/default.nix
+++ b/pkgs/tools/misc/fls/default.nix
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage rec {
   # Cargo.lock is outdated
   cargoPatches = [ ./update-cargo-lock.diff ];
 
-  cargoSha256 = "sha256-MfcrmolPKka9MHCCCvvzRZXC2vl0/XYUz5Bq0C9J5p0=";
+  cargoHash = "sha256-MfcrmolPKka9MHCCCvvzRZXC2vl0/XYUz5Bq0C9J5p0=";
 
   buildNoDefaultFeatures = true;
 

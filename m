From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meilisearch: 1.59.0 -> 1.60.1
Date: Sun, 13 Dec 2026 22:36:50 +0000
Message-ID: <602099.patch.1c0958ab85b3@nixpkgs.nixlore.dev>
In-Reply-To: <602099@nixpkgs.nixlore.dev>
References: <602099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602099/commits/1c0958ab85b320eaf7ed5123641acb7e1e044a06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meilisearch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/meilisearch/package.nix b/pkgs/by-name/me/meilisearch/package.nix
index bfcd30472e74..a3cb57161765 100644
--- a/pkgs/by-name/me/meilisearch/package.nix
+++ b/pkgs/by-name/me/meilisearch/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "meilisearch";
-  version = "1.59.0";
+  version = "1.60.1";
 
   __structuredAttrs = true;
 
@@ -39,12 +39,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       )
     '';
 
-    hash = "sha256-CO3qdkYIhgmLkEz23i+Teh9kixCT3IJZHgNLsgX0Wj4=";
+    hash = "sha256-x86TZbyLVEuXJD4IbT5vOHToeXiWz2Rk5slwBpawrG8=";
   };
 
   cargoBuildFlags = [ "--package=meilisearch" ];
 
-  cargoHash = "sha256-FSZp3oHZv4JFN/qTEjlY1OXJnHJOtxRXLeEydSWRvHw=";
+  cargoHash = "sha256-gIpi7JAo+gvbvPvbF/w34UDi1MP8NXhxSk+WwvWv1pE=";
 
   # Default features include mini dashboard which downloads something from the internet.
   buildNoDefaultFeatures = true;

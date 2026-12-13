From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serie: 0.11.1 -> 0.11.2
Date: Sun, 13 Dec 2026 12:50:13 +0000
Message-ID: <601836.patch.4793f1789c58@nixpkgs.nixlore.dev>
In-Reply-To: <601836@nixpkgs.nixlore.dev>
References: <601836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601836/commits/4793f1789c582aaaf6abe30d47e3ddd0ec5d2039
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serie/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/serie/package.nix b/pkgs/by-name/se/serie/package.nix
index c0865e46e0bb..cd59ce767d32 100644
--- a/pkgs/by-name/se/serie/package.nix
+++ b/pkgs/by-name/se/serie/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "serie";
-  version = "0.11.1";
+  version = "0.11.2";
 
   src = fetchFromGitHub {
     owner = "lusingander";
     repo = "serie";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-mINFpSIDgIbUG1B+UvINMmrgm19I4oYclV+wphHXgLY=";
+    hash = "sha256-eaipcH3P0VXZKIYLR/bjHy0c5P3FEtntMrfobZL35yQ=";
   };
 
-  cargoHash = "sha256-yqT/AmuwmzkIIErpQiLphPpqF+DrcGEJd0QxITJE87M=";
+  cargoHash = "sha256-aP1fOSwm2EUHdyi6EZey4ssi9S9tdFBTIC5XOjAyaxQ=";
 
   nativeCheckInputs = [ gitMinimal ];
 

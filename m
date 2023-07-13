From: "Lenni Hein" <git@lennihein.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] GitKraken: 9.5.1 -> 9.6.0
Date: Thu, 13 Jul 2023 10:38:51 +0000
Message-ID: <243247.patch.7683262d98b8@nixpkgs.nixlore.dev>
In-Reply-To: <243247@nixpkgs.nixlore.dev>
References: <243247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243247/commits/7683262d98b83ed9b40b6ccd6e30b2450e54bd25
X-GitHub-Login: lennihein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/version-management/gitkraken/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
index 0cbbe9d469ef..d81f7198b92e 100644
--- a/pkgs/applications/version-management/gitkraken/default.nix
+++ b/pkgs/applications/version-management/gitkraken/default.nix
@@ -10,24 +10,24 @@ with lib;
 
 let
   pname = "gitkraken";
-  version = "9.5.1";
+  version = "9.6.0";
 
   throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
 
   srcs = {
     x86_64-linux = fetchzip {
       url = "https://release.axocdn.com/linux/GitKraken-v${version}.tar.gz";
-      sha256 = "sha256-irKs0yvz2TrKvF34DMOBdmJvH+Lox/ZVbPSaHAl6Vyo=";
+      sha256 = "sha256-nPJ1TYIsDI4p4pUMwIB7NG7icSR7fZ4HvNErGcCVKDQ=";
     };
 
     x86_64-darwin = fetchzip {
       url = "https://release.axocdn.com/darwin/GitKraken-v${version}.zip";
-      sha256 = "sha256-3g49FBbolEhBgSPanLnrWhfxHR5jg4C1p+70rIrQ2GM=";
+      sha256 = "sha256-StqtiFE1dMQemUJnS4FvboPo6vQd87hwef34KpmFO34=";
     };
 
     aarch64-darwin = fetchzip {
       url = "https://release.axocdn.com/darwin-arm64/GitKraken-v${version}.zip";
-      sha256 = "sha256-8ateh2LswWMOboPASWcYTy6OfK30h7wABIgoZXJ7GTM=";
+      sha256 = "sha256-vEUye95fdwJ6xikRkHPWQPMBcgFVNqsvB1fJm1rvRys=";
     };
   };
 

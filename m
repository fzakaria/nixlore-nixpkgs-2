From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-sbx: 0.55.0 -> 0.56.0
Date: Sun, 13 Dec 2026 04:56:19 +0000
Message-ID: <601682.patch.5988af94fff3@nixpkgs.nixlore.dev>
In-Reply-To: <601682@nixpkgs.nixlore.dev>
References: <601682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601682/commits/5988af94fff343b3aeaae17aaceb0baa50acad73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-sbx/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/do/docker-sbx/package.nix b/pkgs/by-name/do/docker-sbx/package.nix
index 58fb5ca745e8..48fc42752894 100644
--- a/pkgs/by-name/do/docker-sbx/package.nix
+++ b/pkgs/by-name/do/docker-sbx/package.nix
@@ -15,9 +15,9 @@
 }:
 let
   hashes = {
-    "x86_64-linux" = "sha256-grpQDg2hwTm87wd/FqMYQOBLGaDinjLeULD8jlX87AQ=";
-    "aarch64-linux" = "sha256-rBBflGJWvJzzrjIZYsQD4SCuPRhARo1QTybVIpYc0a4=";
-    "aarch64-darwin" = "sha256-NvuCC3Mq7S0cRi4+G4SAxhogV56m7KYs1k1x64sEcvY=";
+    "x86_64-linux" = "sha256-T64uBRevgyuaICyh0m+lkpLuWL4xJVnMmyIl4ptFXtg=";
+    "aarch64-linux" = "sha256-pNS9c/VDtOGjGATzxIVpxRMRrr7slOtyCW2Y/Gj/aYU=";
+    "aarch64-darwin" = "sha256-oSDLkoT6CLAVG/GyX+bvm63u0+Q/MFHCjjUW55vy+6Q=";
   };
   platformName = {
     "x86_64-linux" = "linux-amd64";
@@ -27,7 +27,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "docker-sbx";
-  version = "0.55.0";
+  version = "0.56.0";
   src =
     let
       throwPlat = throw "Unsupported platform ${stdenvNoCC.hostPlatform.system}";

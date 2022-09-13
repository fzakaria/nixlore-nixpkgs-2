From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/pixelfed: remove docbook descriptions.
Date: Tue, 13 Sep 2022 17:03:35 +0000
Message-ID: <191092.patch.7c83f0355f96@nixpkgs.nixlore.dev>
In-Reply-To: <191092@nixpkgs.nixlore.dev>
References: <191092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191092/commits/7c83f0355f96aca6847d65269ce99520271d1980
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/pixelfed.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
index 10ca6ec9551a..1b254d264ec0 100644
--- a/nixos/modules/services/web-apps/pixelfed.nix
+++ b/nixos/modules/services/web-apps/pixelfed.nix
@@ -26,7 +26,7 @@ let
 in {
   options.services = {
     pixelfed = {
-      enable = mkEnableOption "the pixelfed service";
+      enable = mkEnableOption (lib.mdDoc "the pixelfed service");
 
       envFile = mkOption {
         type = types.str;
@@ -165,7 +165,7 @@ in {
       maxUploadSize = mkOption {
         type =  types.ints.positive;
         default = 8;
-        description = ''
+        description = lib.mdDoc ''
       Max upload size in megabytes.
       '';
       };

From: "BrinkOfBailout" <brinkofbailout@i2pmail.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] nixos/keyoxide-web: Changed option description to markdown format, again
Date: Sat, 12 Nov 2022 21:28:58 +0000
Message-ID: <200941.patch.d17d3cf1dd21@nixpkgs.nixlore.dev>
In-Reply-To: <200941@nixpkgs.nixlore.dev>
References: <200941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200941/commits/d17d3cf1dd21e0ad97b417a1bc6239e807c84ac1
X-GitHub-Login: brinkofbailout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/keyoxide-web.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/keyoxide-web.nix b/nixos/modules/services/web-apps/keyoxide-web.nix
index ce421799aee7..ffacad657691 100644
--- a/nixos/modules/services/web-apps/keyoxide-web.nix
+++ b/nixos/modules/services/web-apps/keyoxide-web.nix
@@ -82,12 +82,12 @@ in {
     user = mkOption {
       type = types.str;
       default = "keyoxide-web";
-      description = "The user as which to run Keyoxide-web.";
+      description = mdDoc "The user as which to run Keyoxide-web.";
     };
     group = mkOption {
       type = types.str;
       default = "keyoxide-web";
-      description = "The group as which to run Keyoxide-web.";
+      description = mdDoc "The group as which to run Keyoxide-web.";
     };
 
   };
@@ -95,7 +95,7 @@ in {
   config = mkIf cfg.enable {
 
     systemd.services.keyoxide-web = {
-      description = "Keyoxide Web service";
+      description = mdDoc "Keyoxide Web service";
       documentation = [ "https://docs.keyoxide.org/" ];
 
       wantedBy = [ "multi-user.target" ];

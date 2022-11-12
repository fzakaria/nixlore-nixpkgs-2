From: "BrinkOfBailout" <brinkofbailout@i2pmail.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] nixos/keyoxide-web: remove restricted usage of config in default option arguments
Date: Sat, 12 Nov 2022 21:28:56 +0000
Message-ID: <200941.patch.7bd633de7711@nixpkgs.nixlore.dev>
In-Reply-To: <200941@nixpkgs.nixlore.dev>
References: <200941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200941/commits/7bd633de771116729de6e30f1985c3d5f22cc987
X-GitHub-Login: brinkofbailout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/keyoxide-web.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/keyoxide-web.nix b/nixos/modules/services/web-apps/keyoxide-web.nix
index 0f5d694924d0..ce421799aee7 100644
--- a/nixos/modules/services/web-apps/keyoxide-web.nix
+++ b/nixos/modules/services/web-apps/keyoxide-web.nix
@@ -86,7 +86,7 @@ in {
     };
     group = mkOption {
       type = types.str;
-      default = cfg.user;
+      default = "keyoxide-web";
       description = "The group as which to run Keyoxide-web.";
     };
 

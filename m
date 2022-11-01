From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update nixos/modules/services/web-apps/hedgedoc.nix
Date: Tue, 01 Nov 2022 22:17:17 +0000
Message-ID: <199053.patch.8366277e938c@nixpkgs.nixlore.dev>
In-Reply-To: <199053@nixpkgs.nixlore.dev>
References: <199053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199053/commits/8366277e938cb42860a5cdbba81f73fcbda7a4b5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/hedgedoc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
index f7263e7c2884..0139aa43f6bb 100644
--- a/nixos/modules/services/web-apps/hedgedoc.nix
+++ b/nixos/modules/services/web-apps/hedgedoc.nix
@@ -328,7 +328,7 @@ in
       errorPath = mkOption {
         type = types.nullOr types.str;
         default = "${cfg.package}/public/views/error.ejs";
-        defaultText = literalExpression "\"\$''{cfg.package}/public/views/error.ejs\"";
+        defaultText = literalExpression "\"\${cfg.package}/public/views/error.ejs\"";
         description = lib.mdDoc ''
           Path to the error template file.
           (Non-canonical paths are relative to HedgeDoc's base directory)

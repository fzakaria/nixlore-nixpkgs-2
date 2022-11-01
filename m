From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update nixos/modules/services/web-apps/hedgedoc.nix
Date: Tue, 01 Nov 2022 22:17:19 +0000
Message-ID: <199053.patch.ffdb45874535@nixpkgs.nixlore.dev>
In-Reply-To: <199053@nixpkgs.nixlore.dev>
References: <199053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199053/commits/ffdb45874535e35247bd2a5829b8f43512d3dda9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/hedgedoc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
index 6e092d71cfbe..bc0a0baed8d8 100644
--- a/nixos/modules/services/web-apps/hedgedoc.nix
+++ b/nixos/modules/services/web-apps/hedgedoc.nix
@@ -346,7 +346,7 @@ in
       slidePath = mkOption {
         type = types.nullOr types.str;
         default = "${cfg.package}/public/views/slide.hbs";
-        defaultText = literalExpression "\"\$''{cfg.package}/public/views/slide.hbs\"";
+        defaultText = literalExpression "\"\${cfg.package}/public/views/slide.hbs\"";
         description = lib.mdDoc ''
           Path to the slide template file.
           (Non-canonical paths are relative to HedgeDoc's base directory)

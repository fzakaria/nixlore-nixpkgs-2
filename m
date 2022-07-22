From: "Ilan Joselevich" <56614642+Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services/web-apps/lemmy.nix: Remove space that causes a type error
Date: Fri, 22 Jul 2022 08:27:02 +0000
Message-ID: <182441.patch.d0617a58e226@nixpkgs.nixlore.dev>
In-Reply-To: <182441@nixpkgs.nixlore.dev>
References: <182441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182441/commits/d0617a58e226a267eebeef431b8f3eb45c04f949
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/lemmy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
index 7cd2357c4556..15e616c5d5ec 100644
--- a/nixos/modules/services/web-apps/lemmy.nix
+++ b/nixos/modules/services/web-apps/lemmy.nix
@@ -164,7 +164,7 @@ in
 
         wantedBy = [ "multi-user.target" ];
 
-        after = [ "pict-rs.service " ] ++ lib.optionals cfg.settings.database.createLocally [ "lemmy-postgresql.service" ];
+        after = [ "pict-rs.service" ] ++ lib.optionals cfg.settings.database.createLocally [ "lemmy-postgresql.service" ];
 
         requires = lib.optionals cfg.settings.database.createLocally [ "lemmy-postgresql.service" ];
 

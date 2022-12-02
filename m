From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] resolve typo
Date: Fri, 02 Dec 2022 22:42:17 +0000
Message-ID: <204191.patch.fedd22a02a97@nixpkgs.nixlore.dev>
In-Reply-To: <204191@nixpkgs.nixlore.dev>
References: <204191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204191/commits/fedd22a02a9766bd131d324af63ee9337c0db9ed
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/headscale.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index 9f07bf38a834..29dcb32cd341 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -387,7 +387,7 @@ in
       db_type = mkDefault cfg.database.type;
       db_path = mkDefault cfg.database.path;
 
-      log {
+      log = {
         format = mkDefault cfg.logFormat;
         level = mkDefault cfg.logLevel;
       };

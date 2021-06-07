From: "natto1784" <singh.amneesh1784@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] removed trailing whitespace on line 297
Date: Mon, 07 Jun 2021 17:06:26 +0000
Message-ID: <126094.patch.dbdb851e6728@nixpkgs.nixlore.dev>
In-Reply-To: <126094@nixpkgs.nixlore.dev>
References: <126094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126094/commits/dbdb851e6728cc19d038642dd583fe5ed1f13072
X-GitHub-Login: natto1784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/continuous-integration/hydra/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
index 6eb71201136a..fcd072128558 100644
--- a/nixos/modules/services/continuous-integration/hydra/default.nix
+++ b/nixos/modules/services/continuous-integration/hydra/default.nix
@@ -294,7 +294,7 @@ in
         environment = env // {
           HYDRA_DBI = "${env.HYDRA_DBI};application_name=hydra-init";
         };
-        preStart = 
+        preStart =
         let
           runAs = if config.security.sudo.enable then "${pkgs.sudo}/bin/sudo" else "${pkgs.doas}/bin/doas";
         in ''

From: "goeranh" <go3ranh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] use port type instead of just int
Date: Sat, 29 Jul 2023 14:26:08 +0000
Message-ID: <246056.patch.4aa59a9f158b@nixpkgs.nixlore.dev>
In-Reply-To: <246056@nixpkgs.nixlore.dev>
References: <246056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246056/commits/4aa59a9f158beba0058d538b83a460ef0b0f0566
X-GitHub-Login: go3ranh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jian Lin <75130626+jian-lin@users.noreply.github.com>
---
 nixos/modules/services/web-apps/invoiceplane.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/invoiceplane.nix b/nixos/modules/services/web-apps/invoiceplane.nix
index fe09ce7c0ecf..884f668a7020 100644
--- a/nixos/modules/services/web-apps/invoiceplane.nix
+++ b/nixos/modules/services/web-apps/invoiceplane.nix
@@ -80,7 +80,7 @@ let
           '';
         };
         port = mkOption {
-          type = types.int;
+          type = types.port;
           default = 80;
           example = 8080;
           description = lib.mdDoc "Port for Caddy to listen on";

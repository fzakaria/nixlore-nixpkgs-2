From: "Sivizius" <sivizius@sivizius.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update nixos/modules/services/networking/wg-quick.nix
Date: Mon, 28 Feb 2022 13:25:11 +0000
Message-ID: <162219.patch.40e130668aa9@nixpkgs.nixlore.dev>
In-Reply-To: <162219@nixpkgs.nixlore.dev>
References: <162219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162219/commits/40e130668aa96a395cf5650b7cdfcd76fd9339e9
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: pennae <82953136+pennae@users.noreply.github.com>
---
 nixos/modules/services/networking/wg-quick.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/wg-quick.nix b/nixos/modules/services/networking/wg-quick.nix
index 45fe25c67266..61e9fe5096b1 100644
--- a/nixos/modules/services/networking/wg-quick.nix
+++ b/nixos/modules/services/networking/wg-quick.nix
@@ -18,7 +18,7 @@ let
       };
 
       autostart = mkOption {
-        description = "Start the systemd-unit automatically.";
+        description = "Whether to bring up this interface automatically during boot.";
         default = true;
         example = false;
         type = types.bool;

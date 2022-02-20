From: "jx11r" <jx11r@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/qtile: update examples and descriptions
Date: Sun, 20 Feb 2022 17:05:17 +0000
Message-ID: <161087.patch.787953866e0b@nixpkgs.nixlore.dev>
In-Reply-To: <161087@nixpkgs.nixlore.dev>
References: <161087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161087/commits/787953866e0bb168a281088b19b1c293fdf00d2e
X-GitHub-Login: jx11r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/qtile.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/window-managers/qtile.nix b/nixos/modules/services/x11/window-managers/qtile.nix
index 95440af9cf89..93c858332238 100644
--- a/nixos/modules/services/x11/window-managers/qtile.nix
+++ b/nixos/modules/services/x11/window-managers/qtile.nix
@@ -16,7 +16,6 @@ in
         type = types.package;
         default = pkgs.qtile;
         defaultText = literalExpression "pkgs.qtile";
-        example = literalExpression "pkgs.unstable.qtile";
         description = ''
           Qtile package to use.
         '';
@@ -25,10 +24,10 @@ in
       configFile = mkOption {
         type = with types; nullOr path;
         default = null;
-        defaultText = literalExpression "~/.config/qtile/config.py";
         example = literalExpression "./your_config.py";
         description = ''
           Path to the qtile configuration file.
+          If null, $HOME/.config/qtile/config.py will be used.
         '';
       };
 

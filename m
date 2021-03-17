From: "kat" <me@dork.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/sway: further parity between extraPackages default and defaultText
Date: Wed, 17 Mar 2021 13:40:37 +0000
Message-ID: <116625.patch.5be8697a339f@nixpkgs.nixlore.dev>
In-Reply-To: <116625@nixpkgs.nixlore.dev>
References: <116625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116625/commits/5be8697a339f4382afc8ce282566978a264d7d91
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <rschuetz17@gmail.com>
---
 nixos/modules/programs/sway.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
index ed491ff3d171..107e783c0c21 100644
--- a/nixos/modules/programs/sway.nix
+++ b/nixos/modules/programs/sway.nix
@@ -90,7 +90,7 @@ in {
         rxvt-unicode # For backward compatibility (old default terminal)
       ];
       defaultText = literalExample ''
-        with pkgs; [ swaylock swayidle xwayland rxvt-unicode alacritty dmenu ];
+        with pkgs; [ swaylock swayidle rxvt-unicode alacritty dmenu ];
       '';
       example = literalExample ''
         with pkgs; [

From: "Fritz Otlinghaus" <github@otlingha.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/xmonad: add haskellPackages type"
Date: Mon, 01 Feb 2021 15:59:15 +0000
Message-ID: <111581.patch.91b0341b53e1@nixpkgs.nixlore.dev>
In-Reply-To: <111581@nixpkgs.nixlore.dev>
References: <111581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111581/commits/91b0341b53e1262d9d5ec1b69d06a12063748fb3
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/xmonad.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
index 1ad0bb9ce677..fe8ed3812511 100644
--- a/nixos/modules/services/x11/window-managers/xmonad.nix
+++ b/nixos/modules/services/x11/window-managers/xmonad.nix
@@ -43,7 +43,6 @@ in {
       haskellPackages = mkOption {
         default = pkgs.haskellPackages;
         defaultText = "pkgs.haskellPackages";
-        type = types.package;
         example = literalExample "pkgs.haskell.packages.ghc784";
         description = ''
           haskellPackages used to build Xmonad and other packages.

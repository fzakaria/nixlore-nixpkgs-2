From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix(slick): disable slick greeter by default
Date: Sat, 20 Aug 2022 08:32:45 +0000
Message-ID: <187564.patch.11e29084e1bf@nixpkgs.nixlore.dev>
In-Reply-To: <187564@nixpkgs.nixlore.dev>
References: <187564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187564/commits/11e29084e1bf54338fce2ef999cc4d2a9fcc63a7
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/display-managers/lightdm-greeters/slick.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/display-managers/lightdm-greeters/slick.nix b/nixos/modules/services/x11/display-managers/lightdm-greeters/slick.nix
index 5199f33c0611..d76a1fcbc750 100644
--- a/nixos/modules/services/x11/display-managers/lightdm-greeters/slick.nix
+++ b/nixos/modules/services/x11/display-managers/lightdm-greeters/slick.nix
@@ -27,7 +27,7 @@ in
     services.xserver.displayManager.lightdm.greeters.slick = {
       enable = mkOption {
         type = types.bool;
-        default = true;
+        default = false;
         description = lib.mdDoc ''
           Whether to enable lightdm-slick-greeter as the lightdm greeter.
         '';

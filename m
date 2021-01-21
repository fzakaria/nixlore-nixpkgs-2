From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/libinput: add thiagokokada as maintainer
Date: Thu, 21 Jan 2021 15:00:42 +0000
Message-ID: <110350.patch.0d2f57cc1f9a@nixpkgs.nixlore.dev>
In-Reply-To: <110350@nixpkgs.nixlore.dev>
References: <110350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110350/commits/0d2f57cc1f9aaf0deb77b08289d86ce7a3d2dff5
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/hardware/libinput.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
index 392284e6f3fc..0379fc591efd 100644
--- a/nixos/modules/services/x11/hardware/libinput.nix
+++ b/nixos/modules/services/x11/hardware/libinput.nix
@@ -217,6 +217,7 @@ let cfg = config.services.xserver.libinput;
         ${cfg.${deviceType}.additionalOptions}
   '';
 in {
+  meta.maintainers = with maintainers; [ thiagokokada ];
 
   imports =
     (map (option: mkRenamedOptionModule ([ "services" "xserver" "libinput" option ]) [ "services" "xserver" "libinput" "touchpad" option ]) [

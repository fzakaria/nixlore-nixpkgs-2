From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modprobe: fix typo in boot.modprobeConfig.enable documentation
Date: Tue, 17 Jan 2023 12:17:56 +0000
Message-ID: <211229.patch.2dfc86b8380e@nixpkgs.nixlore.dev>
In-Reply-To: <211229@nixpkgs.nixlore.dev>
References: <211229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211229/commits/2dfc86b8380edf8f8d00c8e25508b565708d6a89
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This typo was introduced in f4d8e64bed05489cdb2af880644f1da4d0fe4eef.
Also remove the dot at the end of the sentence since otherwise there would be two dots in the documentation.
---
 nixos/modules/system/boot/modprobe.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/modprobe.nix b/nixos/modules/system/boot/modprobe.nix
index 54bb7ea9ddd7..d751c4462d3f 100644
--- a/nixos/modules/system/boot/modprobe.nix
+++ b/nixos/modules/system/boot/modprobe.nix
@@ -7,7 +7,7 @@ with lib;
   ###### interface
 
   options = {
-    boot.modprobeConfig.enable = mkEnableOption (lib.mdDoc "modprobe config. This is useful for systemds like containers which do not require a kernel.") // {
+    boot.modprobeConfig.enable = mkEnableOption (lib.mdDoc "modprobe config. This is useful for systems like containers which do not require a kernel") // {
       default = true;
     };
 

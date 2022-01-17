From: "Martino Fontana" <tinozzo123@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxKernel.kernels: enable NINTENDO_FF
Date: Mon, 17 Jan 2022 15:35:53 +0000
Message-ID: <155387.patch.37ac9b37a2ce@nixpkgs.nixlore.dev>
In-Reply-To: <155387@nixpkgs.nixlore.dev>
References: <155387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155387/commits/37ac9b37a2ceb9cba91780f6b9cd878b3607148a
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 93c6b390eb2a..2d2d65c8d295 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -718,6 +718,7 @@ let
       HID_ACRUX_FF       = yes;
       DRAGONRISE_FF      = yes;
       HOLTEK_FF          = yes;
+      NINTENDO_FF        = yes;
       SONY_FF            = yes;
       SMARTJOYPLUS_FF    = yes;
       THRUSTMASTER_FF    = yes;

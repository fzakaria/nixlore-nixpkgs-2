From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <1771332+vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sasquatch: removing pamplemousse from maintainers
Date: Thu, 02 Mar 2023 13:13:36 +0000
Message-ID: <219169.patch.7495b445ee7a@nixpkgs.nixlore.dev>
In-Reply-To: <219169@nixpkgs.nixlore.dev>
References: <219169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219169/commits/7495b445ee7ad2a6bd7376c7cf8ab95b8021b88f
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Asked for their removal in
https://github.com/NixOS/nixpkgs/pull/219169#issuecomment-1597379517
---
 pkgs/tools/filesystems/sasquatch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/sasquatch/default.nix b/pkgs/tools/filesystems/sasquatch/default.nix
index 089fc573181a..715957441128 100644
--- a/pkgs/tools/filesystems/sasquatch/default.nix
+++ b/pkgs/tools/filesystems/sasquatch/default.nix
@@ -56,7 +56,7 @@ let
       homepage = "https://github.com/onekey-sec/sasquatch";
       description = "Set of patches to the standard unsquashfs utility (part of squashfs-tools) that attempts to add support for as many hacked-up vendor-specific SquashFS implementations as possible";
       license = lib.licenses.gpl2Plus;
-      maintainers = with lib.maintainers; [ pamplemousse vlaci ];
+      maintainers = with lib.maintainers; [ vlaci ];
       platforms = lib.platforms.unix;
       mainProgram = if bigEndian then "sasquatch-v4be" else "sasquatch";
     };

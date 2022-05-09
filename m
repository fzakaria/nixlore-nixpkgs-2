From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] nixos/boot/external: DocBook -> Markdown
Date: Mon, 09 May 2022 19:16:38 +0000
Message-ID: <172237.patch.ad6ea546b4da@nixpkgs.nixlore.dev>
In-Reply-To: <172237@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237/commits/ad6ea546b4da50faff7961c2eb260a68aa1c65f6
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/external/external.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/loader/external/external.nix b/nixos/modules/system/boot/loader/external/external.nix
index 300870430866..5cf478e6c83c 100644
--- a/nixos/modules/system/boot/loader/external/external.nix
+++ b/nixos/modules/system/boot/loader/external/external.nix
@@ -14,11 +14,11 @@ in
   };
 
   options.boot.loader.external = {
-    enable = mkEnableOption "use an external tool to install your bootloader";
+    enable = mkEnableOption (lib.mdDoc "use an external tool to install your bootloader");
 
     installHook = mkOption {
       type = with types; path;
-      description = ''
+      description = lib.mdDoc ''
         The full path to a program of your choosing which performs the bootloader installation process.
 
         The program will be called with an argument pointing to the output of the system's toplevel.

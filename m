From: "Markus Partheymueller" <markus.partheymueller@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] boot.loader.systemd-boot: Use mdDocs for description
Date: Fri, 11 Nov 2022 15:23:14 +0000
Message-ID: <200715.patch.edc62e9ad59e@nixpkgs.nixlore.dev>
In-Reply-To: <200715@nixpkgs.nixlore.dev>
References: <200715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200715/commits/edc62e9ad59ecbfad635a1455d3c85fc0d6c1caa
X-GitHub-Login: parthy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 58b061e9b1d1..50b76ee9bd19 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -108,7 +108,7 @@ in {
       default = "";
       example = "";
       type = types.lines;
-      description = ''
+      description = lib.mdDoc ''
         Additional shell commands inserted in the bootloader installer
         script after generating menu entries.
       '';

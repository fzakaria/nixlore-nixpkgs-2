From: "Matt Melling" <mattmelling@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xastir: fix enable option doc string
Date: Sun, 08 Jan 2023 21:35:10 +0000
Message-ID: <209758.patch.f8c8f22104e9@nixpkgs.nixlore.dev>
In-Reply-To: <209758@nixpkgs.nixlore.dev>
References: <209758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209758/commits/f8c8f22104e9aea7b1f9c4ae2074eead2ec98cda
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/xastir.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/xastir.nix b/nixos/modules/programs/xastir.nix
index 0977668d8370..6d5fc59aac50 100644
--- a/nixos/modules/programs/xastir.nix
+++ b/nixos/modules/programs/xastir.nix
@@ -8,7 +8,7 @@ in {
   meta.maintainers = with maintainers; [ melling ];
 
   options.programs.xastir = {
-    enable = mkEnableOption (mdDoc "Enable Xastir Graphical APRS client");
+    enable = mkEnableOption (mdDoc "Xastir Graphical APRS client");
   };
 
   config = mkIf cfg.enable {

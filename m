From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/36] add comment on desktop item
Date: Sun, 24 May 2020 10:52:04 +0000
Message-ID: <88767.patch.2997455292ef@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/2997455292efb6ac6d782d9f6f4078a4bfd2132f
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/phosh-ui.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/phosh-ui.nix b/nixos/modules/programs/phosh-ui.nix
index 4e448d7ff9cf..9e4c458a81ec 100644
--- a/nixos/modules/programs/phosh-ui.nix
+++ b/nixos/modules/programs/phosh-ui.nix
@@ -4,6 +4,7 @@ let
   inherit (lib) mkOption mkIf types;
   cfg = config.programs.phosh-ui;
 
+  # Based on https://source.puri.sm/Librem5/librem5-base/-/blob/4596c1056dd75ac7f043aede07887990fd46f572/default/sm.puri.OSK0.desktop
   oskItem = pkgs.makeDesktopItem {
     name = "sm.puri.OSK0";
     type = "Application";

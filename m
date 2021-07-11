From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update nixos/modules/services/x11/desktop-managers/gnome.nix
Date: Sun, 11 Jul 2021 04:00:34 +0000
Message-ID: <129907.patch.f379c57a5ce0@nixpkgs.nixlore.dev>
In-Reply-To: <129907@nixpkgs.nixlore.dev>
References: <129907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129907/commits/f379c57a5ce001b0ebc1d902001097db7675d72c
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/gnome.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index ef97f5187b5d..01a3e3924920 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -316,7 +316,6 @@ in
 
       # If gnome is installed, build vim for gtk3 too.
       nixpkgs.config.vim.gui = "gtk3";
-      
       # Appstream refresh so gnome picks up new or changed applications without having to restart gnome
       system.activationScripts = {
         appstream.text = "${pkgs.appstream}/bin/appstreamcli refresh-cache --force";

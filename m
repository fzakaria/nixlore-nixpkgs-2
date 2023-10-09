From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cinnamon.cinnamon-gsettings-overrides: Add gsettings-desktop-schemas
Date: Mon, 09 Oct 2023 21:17:21 +0000
Message-ID: <260080.patch.16d8d70a2cc2@nixpkgs.nixlore.dev>
In-Reply-To: <260080@nixpkgs.nixlore.dev>
References: <260080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260080/commits/16d8d70a2cc28b50081921f29aedea1b46471cf8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To override org.gnome.desktop.interface.
---
 pkgs/desktops/cinnamon/cinnamon-gsettings-overrides/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/cinnamon/cinnamon-gsettings-overrides/default.nix b/pkgs/desktops/cinnamon/cinnamon-gsettings-overrides/default.nix
index 30caaaf6e3df..78a4f7d94b65 100644
--- a/pkgs/desktops/cinnamon/cinnamon-gsettings-overrides/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-gsettings-overrides/default.nix
@@ -37,6 +37,7 @@ let
     cinnamon-settings-daemon
     cinnamon-common
     gnome.gnome-terminal
+    gsettings-desktop-schemas
     gtk3
   ] ++ extraGSettingsOverridePackages;
 

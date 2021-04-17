From: "Hernawan Fa'iz Abdillah" <hernawan.faiz.abdillah@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnome3.gnome-flashback: Fix missing xxf86vm
Date: Sat, 17 Apr 2021 07:09:08 +0000
Message-ID: <119690.patch.85d9aa3a8b1f@nixpkgs.nixlore.dev>
In-Reply-To: <119690@nixpkgs.nixlore.dev>
References: <119690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119690/commits/85d9aa3a8b1fef006d0c30f7619a6c0701471604
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix b/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix
index b65d27bb7571..935778aa6490 100644
--- a/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix
+++ b/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix
@@ -25,6 +25,7 @@
 , writeTextFile
 , writeShellScriptBin
 , xkeyboard_config
+, xorg
 , runCommand
 }:
 let
@@ -101,6 +102,7 @@ let
       libcanberra-gtk3
       libpulseaudio
       libxkbfile
+      xorg.libXxf86vm
       polkit
       gdm
       gnome-panel

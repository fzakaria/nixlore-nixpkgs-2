From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pantheon.switchboard-plug-power: remove elementary-settings-daemon from buildInputs
Date: Tue, 21 Dec 2021 02:59:23 +0000
Message-ID: <151501.patch.2b062ac71fff@nixpkgs.nixlore.dev>
In-Reply-To: <151501@nixpkgs.nixlore.dev>
References: <151501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151501/commits/2b062ac71fffcf9a6e68c6cd60e31734ae2ab17d
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked with grep -nr settings-daemon, this is not needed.
---
 pkgs/desktops/pantheon/apps/switchboard-plugs/power/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/power/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/power/default.nix
index 0e8168d299aa..16ed92b45d2d 100644
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/power/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard-plugs/power/default.nix
@@ -7,7 +7,6 @@
 , pkg-config
 , vala
 , libgee
-, elementary-settings-daemon
 , gnome-settings-daemon
 , granite
 , gtk3
@@ -44,7 +43,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     dbus
-    elementary-settings-daemon
     gnome-settings-daemon
     glib
     granite

From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pantheon.elementary-greeter: remove elementary-gtk-theme from buildInputs
Date: Thu, 17 Mar 2022 14:21:43 +0000
Message-ID: <164602.patch.30df52b9315f@nixpkgs.nixlore.dev>
In-Reply-To: <164602@nixpkgs.nixlore.dev>
References: <164602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164602/commits/30df52b9315f441207185bb3aa6a66e4c0cb89bc
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think will work anymore.
The theme is hardcoded and has been added to XDG_DATA_DIRS.
---
 pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix b/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
index 84033e047eb8..06fbfdc078e2 100644
--- a/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
+++ b/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
@@ -60,7 +60,6 @@ stdenv.mkDerivation rec {
   buildInputs = [
     accountsservice
     clutter-gtk # else we get could not generate cargs for mutter-clutter-2
-    elementary-gtk-theme
     elementary-icon-theme
     gnome-settings-daemon
     gdk-pixbuf

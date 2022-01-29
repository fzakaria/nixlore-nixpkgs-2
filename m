From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] pantheon.elementary-files: remove unneeded inputs
Date: Sat, 29 Jan 2022 15:03:08 +0000
Message-ID: <157289.patch.3fd6c227c6e1@nixpkgs.nixlore.dev>
In-Reply-To: <157289@nixpkgs.nixlore.dev>
References: <157289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157289/commits/3fd6c227c6e1cb183adf4e480ba6bb414e511c29
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libdbusmenu-gtk3 is only needed by plank for enable_dbusmenu meson option.
---
 pkgs/desktops/pantheon/apps/elementary-files/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/elementary-files/default.nix b/pkgs/desktops/pantheon/apps/elementary-files/default.nix
index 4b829321c37e..4fb8f975dbca 100644
--- a/pkgs/desktops/pantheon/apps/elementary-files/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-files/default.nix
@@ -21,7 +21,6 @@
 , elementary-dock
 , bamf
 , sqlite
-, libdbusmenu-gtk3
 , zeitgeist
 , glib-networking
 , elementary-icon-theme
@@ -74,7 +73,6 @@ stdenv.mkDerivation rec {
     gtk3
     libcanberra
     libcloudproviders
-    libdbusmenu-gtk3
     libgee
     libgit2-glib
     libhandy

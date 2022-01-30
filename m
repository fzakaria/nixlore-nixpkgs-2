From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] pantheon.elementary-files: remove unneeded inputs
Date: Sun, 30 Jan 2022 14:36:28 +0000
Message-ID: <157402.patch.55299d6ddd64@nixpkgs.nixlore.dev>
In-Reply-To: <157402@nixpkgs.nixlore.dev>
References: <157402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157402/commits/55299d6ddd6446982a19785f3706366cb42a10e2
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libdbusmenu-gtk3 is only needed by plank for enable_dbusmenu meson option.
---
 pkgs/desktops/pantheon/apps/elementary-files/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/elementary-files/default.nix b/pkgs/desktops/pantheon/apps/elementary-files/default.nix
index 5f1d0e9e71fc..4314e74d5af8 100644
--- a/pkgs/desktops/pantheon/apps/elementary-files/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-files/default.nix
@@ -20,7 +20,6 @@
 , elementary-dock
 , bamf
 , sqlite
-, libdbusmenu-gtk3
 , zeitgeist
 , glib-networking
 , elementary-icon-theme
@@ -64,7 +63,6 @@ stdenv.mkDerivation rec {
     gtk3
     libcanberra
     libcloudproviders
-    libdbusmenu-gtk3
     libgee
     libgit2-glib
     libhandy

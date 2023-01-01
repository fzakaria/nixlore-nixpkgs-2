From: "Jan Kaifer" <jan@kaifer.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Test PR
Date: Sun, 01 Jan 2023 15:16:12 +0000
Message-ID: <208638.patch.bd91fcefe27b@nixpkgs.nixlore.dev>
In-Reply-To: <208638@nixpkgs.nixlore.dev>
References: <208638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208638/commits/bd91fcefe27bf4e8eec83de948ad3143a08de3f2
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 52e37c05b39f..875702fbacf2 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -4,7 +4,7 @@ lib.makeScope pkgs.newScope (self: with self; {
   updateScript = callPackage ./update.nix { };
 
   # Temporary helper until gdk-pixbuf supports multiple cache files.
-  # This will go away, do not use outside Nixpkgs.
+  # This will go away, do not use outside nixpkgs.
   _gdkPixbufCacheBuilder_DO_NOT_USE = callPackage ./gdk-pixbuf-cache-builder.nix { };
 
   libsoup = pkgs.libsoup.override { gnomeSupport = true; };

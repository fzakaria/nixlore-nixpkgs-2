From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/36] Removed glib from squeekboard
Date: Sun, 24 May 2020 10:52:06 +0000
Message-ID: <88767.patch.8a98331aa8dc@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/8a98331aa8dc386632461107549a9348afcc4f16
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/squeekboard/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
index a60d289d20be..b27e0550b72f 100644
--- a/pkgs/applications/misc/squeekboard/default.nix
+++ b/pkgs/applications/misc/squeekboard/default.nix
@@ -51,14 +51,12 @@ rustPlatform.buildRustPackage rec {
     pkg-config
     rustc
     cargo
-    glib.dev
-    gtk3.dev
+    gtk3
     wayland
     makeWrapper
   ];
 
   buildInputs = [
-    glib
     gtk3
     gnome3.gnome-desktop
     wayland

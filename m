From: "Jordi Masip" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/36] Update pkgs/applications/misc/squeekboard/default.nix
Date: Sun, 24 May 2020 10:52:00 +0000
Message-ID: <88767.patch.6105a2d02251@nixpkgs.nixlore.dev>
In-Reply-To: <88767@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767/commits/6105a2d02251254e946822114210db2ca15af9f1
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/applications/misc/squeekboard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
index 97f0ccbf4250..dd17b45a2e37 100644
--- a/pkgs/applications/misc/squeekboard/default.nix
+++ b/pkgs/applications/misc/squeekboard/default.nix
@@ -54,8 +54,8 @@ rustPlatform.buildRustPackage rec {
   ];
 
   buildInputs = [
-    glib.dev
-    gtk3.dev
+    glib
+    gtk3
     gnome3.gnome-desktop
     wayland
     wayland-protocols

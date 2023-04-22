From: "0xMRTT" <0xMRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] schemes: init at 0.2.0
Date: Sat, 22 Apr 2023 23:33:45 +0000
Message-ID: <227706.patch.2a06edce7877@nixpkgs.nixlore.dev>
In-Reply-To: <227706@nixpkgs.nixlore.dev>
References: <227706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227706/commits/2a06edce78776fea075b6495ce6addfd47a71f66
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/schemes/default.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/misc/schemes/default.nix b/pkgs/applications/misc/schemes/default.nix
index e252de32fb12..41ec97f8b176 100644
--- a/pkgs/applications/misc/schemes/default.nix
+++ b/pkgs/applications/misc/schemes/default.nix
@@ -1,18 +1,18 @@
 { lib
 , stdenv
 , fetchFromGitLab
-, meson
-, ninja
-, pkg-config
-, gtk4
-, libgee
-, libadwaita
-, gtksourceview5
-, wrapGAppsHook4
 , appstream-glib
 , desktop-file-utils
 , glib
+, gtk4
+, gtksourceview5
+, libadwaita
+, libgee
 , libpanel
+, meson
+, ninja
+, pkg-config
+, wrapGAppsHook4
 }:
 
 stdenv.mkDerivation rec {
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     owner = "chergert";
     repo = "schemes";
     rev = version;
-    sha256 = "sha256-XUC24KzZSU4+F2JZMsydukvAwEGdMxCnkPG6QHnCw6w=";
+    hash = "sha256-XUC24KzZSU4+F2JZMsydukvAwEGdMxCnkPG6QHnCw6w=";
   };
 
   nativeBuildInputs = [
@@ -47,7 +47,6 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Edit GtkSourceView style-schemes for an application or platform";
     homepage = "https://gitlab.gnome.org/chergert/schemes";
-    mainProgram = "schemes";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ _0xMRTT ];
     platforms = platforms.linux;

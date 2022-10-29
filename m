From: "jo!" <me@j0.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] paper-note: refactor, removed redundant nativeBuildInputs
Date: Sat, 29 Oct 2022 01:12:09 +0000
Message-ID: <198370.patch.04debedbb124@nixpkgs.nixlore.dev>
In-Reply-To: <198370@nixpkgs.nixlore.dev>
References: <198370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198370/commits/04debedbb12453830af4db2915cd7a259b99998c
X-GitHub-Login: j0lol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/paper-note/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/office/paper-note/default.nix b/pkgs/applications/office/paper-note/default.nix
index b1b8b38e56bd..6530c3f80069 100644
--- a/pkgs/applications/office/paper-note/default.nix
+++ b/pkgs/applications/office/paper-note/default.nix
@@ -3,11 +3,8 @@
 , fetchFromGitLab
 , meson
 , ninja
-, cmake
 , pkg-config
-, python3
 , vala
-, glib
 , gtk4
 , libgee
 , libadwaita
@@ -31,10 +28,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     meson
-    glib
     ninja
     vala
-    python3
     pkg-config
     wrapGAppsHook4
     appstream-glib

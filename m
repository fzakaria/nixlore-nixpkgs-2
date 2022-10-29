From: "jo!" <me@j0.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] paper-note: fix moved dependencies to buildinputs
Date: Sat, 29 Oct 2022 01:12:11 +0000
Message-ID: <198370.patch.f80a0993d035@nixpkgs.nixlore.dev>
In-Reply-To: <198370@nixpkgs.nixlore.dev>
References: <198370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198370/commits/f80a0993d0355c9314b545cff9dac135a60153ca
X-GitHub-Login: j0lol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/paper-note/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/paper-note/default.nix b/pkgs/applications/office/paper-note/default.nix
index f13fbc8829ab..18ab6250d028 100644
--- a/pkgs/applications/office/paper-note/default.nix
+++ b/pkgs/applications/office/paper-note/default.nix
@@ -34,14 +34,14 @@ stdenv.mkDerivation rec {
     wrapGAppsHook4
     appstream-glib
     desktop-file-utils
-    libadwaita
-    libgee
-    gtksourceview5
     blueprint-compiler
   ];
 
   buildInputs = [
     gtk4
+    libadwaita
+    libgee
+    gtksourceview5
   ];
 
   postInstall = ''

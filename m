From: "lasers" <lasers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] desmume: add wrapGAppsHook
Date: Thu, 23 Feb 2023 12:40:44 +0000
Message-ID: <217837.patch.2275649fd6a1@nixpkgs.nixlore.dev>
In-Reply-To: <217837@nixpkgs.nixlore.dev>
References: <217837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217837/commits/2275649fd6a18f1e326c821e04b774e1b07a11e4
X-GitHub-Login: lasers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/desmume/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/emulators/desmume/default.nix b/pkgs/applications/emulators/desmume/default.nix
index 2b3deaba653b..63ebe0720287 100644
--- a/pkgs/applications/emulators/desmume/default.nix
+++ b/pkgs/applications/emulators/desmume/default.nix
@@ -6,6 +6,7 @@
 , agg
 , alsa-lib
 , desktop-file-utils
+, wrapGAppsHook
 , gtk3
 , intltool
 , libGLU
@@ -42,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    wrapGAppsHook
     desktop-file-utils
     intltool
     libtool

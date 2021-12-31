From: "ElXreno" <elxreno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/26] flatpak-builder: remove libdwarf dependency
Date: Fri, 31 Dec 2021 11:39:13 +0000
Message-ID: <152915.patch.95f9a70b4814@nixpkgs.nixlore.dev>
In-Reply-To: <152915@nixpkgs.nixlore.dev>
References: <152915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152915/commits/95f9a70b481464e3d64743ad5f4c481cc1a77e9e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/flatpak/flatpak-builder/commit/ee8b921e9169e3f46a5e0e62b2bc583ecebdfe96

Co-authored-by: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/development/tools/flatpak-builder/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/tools/flatpak-builder/default.nix b/pkgs/development/tools/flatpak-builder/default.nix
index 4e96294fe3e0..bc13fa471114 100644
--- a/pkgs/development/tools/flatpak-builder/default.nix
+++ b/pkgs/development/tools/flatpak-builder/default.nix
@@ -32,7 +32,6 @@
 , gnutar
 , json-glib
 , libcap
-, libdwarf
 , libsoup
 , libyaml
 , ostree
@@ -106,7 +105,6 @@ in stdenv.mkDerivation rec {
     glib
     json-glib
     libcap
-    libdwarf
     libsoup
     libxml2
     libyaml

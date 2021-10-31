From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kaffeine: formatting
Date: Sun, 31 Oct 2021 12:01:43 +0000
Message-ID: <143985.patch.504c3f672f7c@nixpkgs.nixlore.dev>
In-Reply-To: <143985@nixpkgs.nixlore.dev>
References: <143985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143985/commits/504c3f672f7c9f12f4be22bd54860c1349a9eea4
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/video/kaffeine/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/kaffeine/default.nix b/pkgs/applications/video/kaffeine/default.nix
index 896377044be6..0d21d7b6f26a 100644
--- a/pkgs/applications/video/kaffeine/default.nix
+++ b/pkgs/applications/video/kaffeine/default.nix
@@ -12,9 +12,11 @@
 , wrapQtAppsHook
 , qtx11extras
 }:
-stdenv.mkDerivation rec{
+
+stdenv.mkDerivation rec {
   pname = "kaffeine";
   version = "2.0.18";
+
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     repo = pname;
@@ -22,11 +24,13 @@ stdenv.mkDerivation rec{
     rev = "v${version}";
     hash = "sha256-FOaS9gkzkHglbsNBNMwjzbHCNQg3Mbf+9so/Vfbaquc=";
   };
+
   nativeBuildInputs = [
     cmake
     extra-cmake-modules
     wrapQtAppsHook
   ];
+
   buildInputs = [
     libvlc
     libX11
@@ -35,6 +39,7 @@ stdenv.mkDerivation rec{
     kdelibs4support
     libXScrnSaver
   ];
+
   meta = with lib; {
     description = "KDE media player";
     homepage = "http://kaffeine.kde.org/";

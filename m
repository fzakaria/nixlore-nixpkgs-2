From: "Ethan Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] make changes
Date: Sat, 27 Mar 2021 22:32:25 +0000
Message-ID: <117846.patch.b6d16890200b@nixpkgs.nixlore.dev>
In-Reply-To: <117846@nixpkgs.nixlore.dev>
References: <117846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117846/commits/b6d16890200b3ca0742b5bf4a4111b0e6cd2f13b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/bitflowers/default.nix        | 62 ++-----------------
 1 file changed, 5 insertions(+), 57 deletions(-)

diff --git a/pkgs/applications/blockchains/bitflowers/default.nix b/pkgs/applications/blockchains/bitflowers/default.nix
index d346ab184e38..358c5fd03017 100644
--- a/pkgs/applications/blockchains/bitflowers/default.nix
+++ b/pkgs/applications/blockchains/bitflowers/default.nix
@@ -1,25 +1,7 @@
-{ lib, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, bitcoin
-, libtool
-, libglvnd
-, miniupnpc
-, db
-, qt4
-, gl117
-, zmqpp
-, qtbase
-, qtmultimedia
+{ lib
+, stdenv
 , qmake
-, qtcreator
-, qttools
-, boost
-, libdbusmenu
-, qrencode
-, protobuf
-, protobufc
+, fetchFromGitHub
 , wrapQtAppsHook }:
 
 stdenv.mkDerivation rec {
@@ -37,45 +19,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     qmake
-    qt4
-    qtbase
-    bitcoin
-    gl117
-    libdbusmenu
-    qtmultimedia
-    db
-    qrencode
-    qtcreator
-    qttools
     wrapQtAppsHook
-    libtool
-    libglvnd
-    zmqpp
-    protobuf
-    miniupnpc
-    protobufc
   ];
 
-  buildInputs = [
-    wrapQtAppsHook
-    qt4
-    qttools
-    libdbusmenu
-    qrencode
-    qtbase
-    bitcoin
-    qtmultimedia
-
-    zmqpp
-    protobuf
-    protobufc
-    db
-    libtool
-    boost
-    miniupnpc
-    gl117
-    libglvnd
-  ];
+  # buildInputs = [
+  # ];
   meta = with lib; {
     homepage = "https://bit-flowers.com/";
     longDescription = ''

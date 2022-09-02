From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/25] disable patches
Date: Fri, 02 Sep 2022 20:01:40 +0000
Message-ID: <189504.patch.8a682311e6f8@nixpkgs.nixlore.dev>
In-Reply-To: <189504@nixpkgs.nixlore.dev>
References: <189504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189504/commits/8a682311e6f839396723e17392eef7bf461bc914
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/qtcreator/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
index 5467b7fdcd24..5274e2747f03 100644
--- a/pkgs/development/tools/qtcreator/default.nix
+++ b/pkgs/development/tools/qtcreator/default.nix
@@ -73,6 +73,7 @@ stdenv.mkDerivation rec {
   '';
 */
 
+/*
   postPatch = ''
     cp -v ${./icore.cpp} src/plugins/coreplugin/icore.cpp
     cp -v ${./qtc.qbs} qbs/modules/qtc/qtc.qbs
@@ -80,6 +81,7 @@ stdenv.mkDerivation rec {
     cp -v ${./QtCreatorAPI.cmake} cmake/QtCreatorAPI.cmake
     cp -v ${./QtCreatorAPIInternal.cmake} cmake/QtCreatorAPIInternal.cmake
   '';
+*/
 
   cmakeFlags = [
     # workaround for missing CMAKE_INSTALL_DATAROOTDIR

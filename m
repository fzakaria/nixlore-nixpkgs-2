From: "Raphael Robatsch" <raphael-git@tapesoftware.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtbase: don't retain cmake as a runtime dependency
Date: Mon, 30 Jan 2023 20:44:08 +0000
Message-ID: <213640.patch.a0d3c92c192f@nixpkgs.nixlore.dev>
In-Reply-To: <213640@nixpkgs.nixlore.dev>
References: <213640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213640/commits/a0d3c92c192ff2a7401e54c64ce9950538072aca
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtbase.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
index ae89c223d2df..7c24c8167274 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -253,6 +253,11 @@ stdenv.mkDerivation rec {
     "bin/qdbusxml2cpp"
     "bin/qlalr"
     "bin/qmake"
+    "bin/qmake6"
+    "bin/qt-cmake"
+    "bin/qt-cmake-private"
+    "bin/qt-cmake-private-install.cmake"
+    "bin/qt-cmake-standalone-test"
     "bin/rcc"
     "bin/syncqt.pl"
     "bin/uic"

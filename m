From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtwebengine: pin to ffmpeg_4
Date: Sat, 25 Mar 2023 02:19:20 +0000
Message-ID: <222988.patch.9a646316b190@nixpkgs.nixlore.dev>
In-Reply-To: <222988@nixpkgs.nixlore.dev>
References: <222988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222988/commits/9a646316b1908c8611af534ebd0a79190dd44850
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As Unmodified ffmpeg >= 5.0 is not supported by upstream
---
 pkgs/development/libraries/qt-6/modules/qtwebengine.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
index f8f52763496a..22d1e497f4ff 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
@@ -55,7 +55,7 @@
 , openbsm
 , runCommand
 , writeScriptBin
-, ffmpeg
+, ffmpeg_4
 , lib
 , stdenv
 , glib
@@ -173,7 +173,7 @@ qtModule {
     re2
 
     libevent
-    ffmpeg
+    ffmpeg_4
 
     dbus
     zlib

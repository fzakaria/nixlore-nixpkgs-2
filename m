From: =?utf-8?q?G=C3=A9rald_Lelong?= <lelong.gerald@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] qt5.qtserialbus: 5.15 (#134711)
Date: Fri, 20 Aug 2021 01:13:31 +0000
Message-ID: <134916.patch.b3dcb1918449@nixpkgs.nixlore.dev>
In-Reply-To: <134916@nixpkgs.nixlore.dev>
References: <134916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134916/commits/b3dcb1918449143930d49f0c35186e51b29c1077
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* qt5.qtserialbus: 5.14, 5.15

* take back qtserialbus from qt 5.14
---
 pkgs/development/libraries/qt-5/5.15/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index f2dd7e971f31..59c2c7048044 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -200,6 +200,7 @@ let
       qtquickcontrols2 = callPackage ../modules/qtquickcontrols2.nix {};
       qtscript = callPackage ../modules/qtscript.nix {};
       qtsensors = callPackage ../modules/qtsensors.nix {};
+      qtserialbus = callPackage ../modules/qtserialbus.nix {};
       qtserialport = callPackage ../modules/qtserialport.nix {};
       qtspeech = callPackage ../modules/qtspeech.nix {};
       qtsvg = callPackage ../modules/qtsvg.nix {};

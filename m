From: =?utf-8?q?G=C3=A9rald_Lelong?= <lelong.gerald@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] take back qtserialbus from qt 5.14
Date: Wed, 18 Aug 2021 20:48:26 +0000
Message-ID: <134711.patch.2cfd4324cbb4@nixpkgs.nixlore.dev>
In-Reply-To: <134711@nixpkgs.nixlore.dev>
References: <134711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134711/commits/2cfd4324cbb49d1c21188df8e44043ef02ca4222
X-GitHub-Login: lelongg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/5.14/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/5.14/default.nix b/pkgs/development/libraries/qt-5/5.14/default.nix
index 0096e8111676..45cf6209ea08 100644
--- a/pkgs/development/libraries/qt-5/5.14/default.nix
+++ b/pkgs/development/libraries/qt-5/5.14/default.nix
@@ -170,7 +170,6 @@ let
       qtquickcontrols2 = callPackage ../modules/qtquickcontrols2.nix {};
       qtscript = callPackage ../modules/qtscript.nix {};
       qtsensors = callPackage ../modules/qtsensors.nix {};
-      qtserialbus = callPackage ../modules/qtserialbus.nix {};
       qtserialport = callPackage ../modules/qtserialport.nix {};
       qtspeech = callPackage ../modules/qtspeech.nix {};
       qtsvg = callPackage ../modules/qtsvg.nix {};

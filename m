From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] qt6.qtwebengine: disable cmake trace [DRAFT]
Date: Sat, 16 Oct 2021 14:45:58 +0000
Message-ID: <141883.patch.78a641133acf@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/78a641133acf381b262b1d1561f289050aea456c
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtwebengine.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
index a2d7ac916530..c1c1b59f4c5f 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
@@ -1,5 +1,3 @@
-# TODO https://github.com/qt/qtwebengine/releases/tag/v6.2.2
-
 { qtModule
 , qtdeclarative, qtwebchannel
 
@@ -39,8 +37,6 @@ qtModule {
   doCheck = true;
   outputs = [ "bin" "dev" "out" ];
 
-  cmakeFlags = [ "--trace-expand" ]; # debug
-
   enableParallelBuilding = true;
 
   # debug: install is failing

From: "rewine" <lhongxu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qt5compat: clear up build inputs
Date: Wed, 24 May 2023 01:47:59 +0000
Message-ID: <233715.patch.ad617cad83cb@nixpkgs.nixlore.dev>
In-Reply-To: <233715@nixpkgs.nixlore.dev>
References: <233715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233715/commits/ad617cad83cbed749f994b109fa46e59cfa5cbb5
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qt5compat.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qt5compat.nix b/pkgs/development/libraries/qt-6/modules/qt5compat.nix
index cba0651a2c46..f3a62b7b5ec9 100644
--- a/pkgs/development/libraries/qt-6/modules/qt5compat.nix
+++ b/pkgs/development/libraries/qt-6/modules/qt5compat.nix
@@ -9,5 +9,5 @@
 qtModule {
   pname = "qt5compat";
   qtInputs = [ qtbase qtdeclarative ];
-  buildInputs = [ libiconv icu openssl openssl ];
+  buildInputs = [ libiconv icu openssl ];
 }

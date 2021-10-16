From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] qt6.qtimageformats: remove hasPlugins TODO rebase fixup e39bd1ec8
Date: Sat, 16 Oct 2021 14:45:17 +0000
Message-ID: <141883.patch.5ef129a527af@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/5ef129a527af273fcdaafec9affa0df96e3f0b07
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtimageformats.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtimageformats.nix b/pkgs/development/libraries/qt-6/modules/qtimageformats.nix
index 95017d058ceb..0e8786dcc6dd 100644
--- a/pkgs/development/libraries/qt-6/modules/qtimageformats.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtimageformats.nix
@@ -11,5 +11,5 @@ qtModule {
   pname = "qtimageformats";
   qtInputs = [ qtbase ];
   buildInputs = [ libwebp jasper libmng libtiff libglvnd vulkan-headers ];
-  hasPlugins = true;
+  outputs = [ "out" "dev" "bin" ];
 }

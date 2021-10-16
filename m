From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] qt6.qtsvg: remove hasPlugins TODO rebase fixup e8fb605f3
Date: Sat, 16 Oct 2021 14:45:18 +0000
Message-ID: <141883.patch.66d6993f112c@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/66d6993f112c33afc3e51cc3ab7c9a73c36cb340
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtsvg.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtsvg.nix b/pkgs/development/libraries/qt-6/modules/qtsvg.nix
index 69e5f79adb1b..9f9e8ba9081e 100644
--- a/pkgs/development/libraries/qt-6/modules/qtsvg.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtsvg.nix
@@ -13,5 +13,5 @@ qtModule {
   qtInputs = [ qtbase ];
   buildInputs = [ libwebp jasper libmng zlib libglvnd libxkbcommon vulkan-headers ];
   nativeBuildInputs = [ pkg-config ];
-  hasPlugins = true;
+  outputs = [ "out" "dev" "bin" ];
 }

From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] qt6.qtwayland: remove hasPlugins TODO rebase fixup 67fb0e6a2
Date: Sat, 16 Oct 2021 14:45:19 +0000
Message-ID: <141883.patch.c89fb9dcadf2@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/c89fb9dcadf29319e71e033965b2c03f645cb0e1
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtwayland.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwayland.nix b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
index 11286157e8eb..48f8c4d54946 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwayland.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwayland.nix
@@ -14,5 +14,5 @@ qtModule {
   qtInputs = [ qtbase ];
   buildInputs = [ wayland pkg-config xlibs.libxcb xlibs.libxcb.dev
     libglvnd libxkbcommon vulkan-headers libX11 libXcomposite ];
-  hasPlugins = true;
+  outputs = [ "out" "dev" "bin" ];
 }

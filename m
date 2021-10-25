From: "Thomas Torsney-Weir" <torsneyt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix whitespacing
Date: Mon, 25 Oct 2021 09:59:40 +0000
Message-ID: <142841.patch.8fa0127ca9d6@nixpkgs.nixlore.dev>
In-Reply-To: <142841@nixpkgs.nixlore.dev>
References: <142841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142841/commits/8fa0127ca9d6549abc05583b01dbbba7b9d47554
X-GitHub-Login: gabysbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/imagej/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/imagej/default.nix b/pkgs/applications/graphics/imagej/default.nix
index cd5eea0df2e6..4af139b08443 100644
--- a/pkgs/applications/graphics/imagej/default.nix
+++ b/pkgs/applications/graphics/imagej/default.nix
@@ -59,7 +59,7 @@ in stdenv.mkDerivation rec {
   postFixup = lib.optionalString stdenv.isLinux ''
     makeWrapper ${jre}/bin/java $out/bin/imagej \
       ''${gappsWrapperArgs[@]} \
-      --add-flags "-jar $out/share/java/ij.jar -ijpath $out/share" 
+      --add-flags "-jar $out/share/java/ij.jar -ijpath $out/share"
 
     install -Dm644 ${icon} $out/share/icons/hicolor/128x128/apps/imagej.png
     substituteInPlace $out/share/applications/ImageJ.desktop \

From: "materus" <materus@podkos.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] obs-studio: format comments
Date: Thu, 05 Oct 2023 16:35:40 +0000
Message-ID: <259216.patch.6f1a7f8dc82b@nixpkgs.nixlore.dev>
In-Reply-To: <259216@nixpkgs.nixlore.dev>
References: <259216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259216/commits/6f1a7f8dc82b7e59a0b236de0c72c334a674ce09
X-GitHub-Login: materusPL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/obs-studio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index a681def6a4a8..d01c21a2d42e 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -145,7 +145,7 @@ stdenv.mkDerivation rec {
       blackmagic-desktop-video
     ];
   in ''
-    #Remove libcef before patchelf, otherwise it will fail
+    # Remove libcef before patchelf, otherwise it will fail
     rm  $out/lib/obs-plugins/libcef.so
 
     qtWrapperArgs+=(
@@ -158,7 +158,7 @@ stdenv.mkDerivation rec {
     addOpenGLRunpath $out/lib/lib*.so
     addOpenGLRunpath $out/lib/obs-plugins/*.so
 
-    #Link libcef again after patchelf for other libs
+    # Link libcef again after patchelfing other libs
     ln -s ${libcef}/lib/libcef.so $out/lib/obs-plugins/libcef.so
   '';
 

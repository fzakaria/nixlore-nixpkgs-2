From: =?utf-8?q?PedroHLC_=E2=98=AD?= <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vulkan-caps-viewer: add meta.mainProgram
Date: Wed, 10 Aug 2022 15:23:51 +0000
Message-ID: <185931.patch.633eb5e6506f@nixpkgs.nixlore.dev>
In-Reply-To: <185931@nixpkgs.nixlore.dev>
References: <185931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185931/commits/633eb5e6506fcac36f058aa0b13b2eca206df756
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/vulkan-caps-viewer/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/graphics/vulkan-caps-viewer/default.nix b/pkgs/tools/graphics/vulkan-caps-viewer/default.nix
index 8b206c7b301b..7b6a43b43331 100644
--- a/pkgs/tools/graphics/vulkan-caps-viewer/default.nix
+++ b/pkgs/tools/graphics/vulkan-caps-viewer/default.nix
@@ -45,6 +45,7 @@ stdenv.mkDerivation rec {
   installFlags = [ "INSTALL_ROOT=$(out)" ];
 
   meta = with lib; {
+    mainProgram = "vulkanCapsViewer";
     description = "Vulkan hardware capability viewer";
     longDescription = ''
       Client application to display hardware implementation details for GPUs supporting the Vulkan API by Khronos.

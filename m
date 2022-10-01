From: "colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-desktop: update electron 19 -> 20
Date: Sat, 01 Oct 2022 00:58:15 +0000
Message-ID: <193799.patch.83708a3cb4d4@nixpkgs.nixlore.dev>
In-Reply-To: <193799@nixpkgs.nixlore.dev>
References: <193799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193799/commits/83708a3cb4d439d54edb6b5d50cb5a0161333f07
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream updated the electron dependency on 2022/08/19:
- <https://github.com/vector-im/element-desktop/commit/868e45a4a23f7d56c7bfd9ccc95b65a1c55aff2a>

built for x86_64 and aarch64; tested on x86_64 under sway
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4987d1e06c0f..450dda6e3e66 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3817,7 +3817,7 @@ with pkgs;
 
   element-desktop = callPackage ../applications/networking/instant-messengers/element/element-desktop.nix {
     inherit (darwin.apple_sdk.frameworks) Security AppKit CoreServices;
-    electron = electron_19;
+    electron = electron_20;
   };
   element-desktop-wayland = writeScriptBin "element-desktop" ''
     #!/bin/sh

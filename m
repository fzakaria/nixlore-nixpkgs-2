From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/54] apple_sdk.frameworks.GameKit: Fix Headers/GameKit.h:19:9: fatal error: 'GameController/GameController.h' file not found
Date: Fri, 06 Nov 2020 07:45:35 +0000
Message-ID: <103002.patch.dccf84b164fb@nixpkgs.nixlore.dev>
In-Reply-To: <103002@nixpkgs.nixlore.dev>
References: <103002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103002/commits/dccf84b164fb76e3b9b93c80d94e8c30426dfa6e
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 097c084048d1..76d4156733ae 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -52,7 +52,7 @@ with frameworks; with libs; {
   GLUT                    = [ OpenGL ];
   GSS                     = [];
   GameController          = [];
-  GameKit                 = [ Cocoa Foundation GameplayKit MetalKit SceneKit SpriteKit ];
+  GameKit                 = [ Cocoa Foundation GameController GameplayKit MetalKit SceneKit SpriteKit ];
   GameplayKit             = [];
   Hypervisor              = [];
   ICADevices              = [ Carbon IOBluetooth ];

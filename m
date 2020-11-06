From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/54] apple_sdk.frameworks.IMServicePlugIN: Fix ld: framework not found GameKit
Date: Fri, 06 Nov 2020 07:46:16 +0000
Message-ID: <103002.patch.33338452cefe@nixpkgs.nixlore.dev>
In-Reply-To: <103002@nixpkgs.nixlore.dev>
References: <103002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103002/commits/33338452cefeb8671011fc23a681fa2ae7b2eeb7
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index cfe750817a8c..4d6c278acc34 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -63,7 +63,7 @@ with frameworks; with libs; {
   GameplayKit             = [ SpriteKit ];
   Hypervisor              = [];
   ICADevices              = [ Carbon IOBluetooth ];
-  IMServicePlugIn         = [];
+  IMServicePlugIn         = [ GameKit ];
   IOBluetoothUI           = [ IOBluetooth ];
   IOKit                   = [];
   IOSurface               = [ IOKit xpc ];

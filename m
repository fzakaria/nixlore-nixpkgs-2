From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/54] apple_sdk.frameworks.SpriteKit: Fix Headers/SKView.h:34:9: fatal error: 'Cocoa/Cocoa.h' file not found
Date: Fri, 06 Nov 2020 07:46:02 +0000
Message-ID: <103002.patch.46995fc084b9@nixpkgs.nixlore.dev>
In-Reply-To: <103002@nixpkgs.nixlore.dev>
References: <103002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103002/commits/46995fc084b9af6280b174551219305e77c1f3ea
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index a3bb9acb175a..6a360e6c0584 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -110,7 +110,7 @@ with frameworks; with libs; {
   Social                  = [];
   # Available with SDK 10.15
   Speech                  = [];
-  SpriteKit               = [ AppKit ];
+  SpriteKit               = [ AppKit Cocoa ];
   StoreKit                = [];
   SyncServices            = [];
   # Available with SDK 10.15

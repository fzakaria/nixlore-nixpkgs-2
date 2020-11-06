From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/54] apple_sdk.frameworks.SceneKit: Fix Headers/SceneKitTypes.h:11:9: fatal error: 'QuartzCore/QuartzCore.h' file not found
Date: Fri, 06 Nov 2020 07:46:14 +0000
Message-ID: <103002.patch.a71ce31a44e7@nixpkgs.nixlore.dev>
In-Reply-To: <103002@nixpkgs.nixlore.dev>
References: <103002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103002/commits/a71ce31a44e7e0e046c34b08bde40f1a13c5cbaf
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 91fe48d0c012..1cb55aecfc31 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -108,7 +108,7 @@ with frameworks; with libs; {
   QTKit                   = [ CoreMediaIO CoreMedia MediaToolbox QuickTime VideoToolbox ];
   QuickLook               = [ ApplicationServices ];
   SafariServices          = [ AppKit ];
-  SceneKit                = [ GLKit ];
+  SceneKit                = [ GLKit QuartzCore ];
   ScreenSaver             = [ AppKit ];
   Scripting               = [];
   ScriptingBridge         = [];

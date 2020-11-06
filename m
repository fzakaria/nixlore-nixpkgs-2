From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/54] apple_sdk.frameworks.SceneKit: Fix Headers/SceneKitTypes.h:12:9: fatal error: 'GLKit/GLKMathTypes.h' file not found
Date: Fri, 06 Nov 2020 07:45:33 +0000
Message-ID: <103002.patch.54f5405055df@nixpkgs.nixlore.dev>
In-Reply-To: <103002@nixpkgs.nixlore.dev>
References: <103002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103002/commits/54f5405055df232f93af14ce4f7c20d37710efd0
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 542ecf2ac316..1f7beaaeaed3 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -90,7 +90,7 @@ with frameworks; with libs; {
   PubSub                  = [];
   QTKit                   = [ CoreMediaIO CoreMedia MediaToolbox QuickTime VideoToolbox ];
   QuickLook               = [ ApplicationServices ];
-  SceneKit                = [];
+  SceneKit                = [ GLKit ];
   ScreenSaver             = [];
   Scripting               = [];
   ScriptingBridge         = [];

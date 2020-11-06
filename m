From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/54] apple_sdk.frameworks.SceneKit: Fix Headers/SCNView.h:7:9: fatal error: 'AppKit/AppKit.h' file not found
Date: Fri, 06 Nov 2020 07:46:15 +0000
Message-ID: <103002.patch.7caccc9f8be4@nixpkgs.nixlore.dev>
In-Reply-To: <103002@nixpkgs.nixlore.dev>
References: <103002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103002/commits/7caccc9f8be4ab7592500dc7e07736a002e35962
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 1cb55aecfc31..cfe750817a8c 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -108,7 +108,7 @@ with frameworks; with libs; {
   QTKit                   = [ CoreMediaIO CoreMedia MediaToolbox QuickTime VideoToolbox ];
   QuickLook               = [ ApplicationServices ];
   SafariServices          = [ AppKit ];
-  SceneKit                = [ GLKit QuartzCore ];
+  SceneKit                = [ AppKit GLKit QuartzCore ];
   ScreenSaver             = [ AppKit ];
   Scripting               = [];
   ScriptingBridge         = [];

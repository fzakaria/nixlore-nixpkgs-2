From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/54] apple_sdk.frameworks.ScreenSaver: Fix Headers/ScreenSaverView.h:8:9: fatal error: 'AppKit/AppKit.h' file not found
Date: Fri, 06 Nov 2020 07:45:54 +0000
Message-ID: <103002.patch.c0ca3fc9c0d9@nixpkgs.nixlore.dev>
In-Reply-To: <103002@nixpkgs.nixlore.dev>
References: <103002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103002/commits/c0ca3fc9c0d93e68d058bfa8d591fb68574212fd
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 053237bc0c38..8d4685b39dc1 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -96,7 +96,7 @@ with frameworks; with libs; {
   QuickLook               = [ ApplicationServices ];
   SafariServices          = [ AppKit ];
   SceneKit                = [ GLKit ];
-  ScreenSaver             = [];
+  ScreenSaver             = [ AppKit ];
   Scripting               = [];
   ScriptingBridge         = [];
   Security                = [ IOKit ];

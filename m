From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/54] apple_sdk.frameworks.Quartz: Fix Headers/IKDeviceBrowserView.h:12:9: fatal error: 'ImageCaptureCore/ImageCaptureCore.h' file not found
Date: Fri, 06 Nov 2020 07:45:39 +0000
Message-ID: <103002.patch.bfcc28aef032@nixpkgs.nixlore.dev>
In-Reply-To: <103002@nixpkgs.nixlore.dev>
References: <103002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103002/commits/bfcc28aef0325b798790fb97924d335943c14a2b
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index d5c7ed6b77bc..34ec35cc9372 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -120,7 +120,7 @@ with frameworks; with libs; {
   IOBluetooth         = [ IOKit ];
   JavaVM              = [];
   OpenDirectory       = [];
-  Quartz              = [ AppKit Cocoa QuickLook QTKit ];
+  Quartz              = [ AppKit Cocoa ImageCaptureCore QuickLook QTKit ];
   QuartzCore          = [ ApplicationServices CoreVideo OpenCL CoreImage Metal ];
   QuickTime           = [ ApplicationServices AudioUnit Carbon CoreAudio CoreServices OpenGL QuartzCore ];
 

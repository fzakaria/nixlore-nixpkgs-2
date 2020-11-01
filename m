From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] apple_sdk.frameworks.Quartz: Fix Headers/IKDeviceBrowserView.h:12:9: fatal error: 'ImageCaptureCore/ImageCaptureCore.h' file not found
Date: Sun, 01 Nov 2020 01:35:19 +0000
Message-ID: <102306.patch.755b6133f58d@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/755b6133f58dad3aa805340808993f4c8829f91c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 64f98a83ecc1..37ef15dca31d 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -121,7 +121,7 @@ with frameworks; with libs; {
   IOBluetooth         = { inherit CoreBluetooth IOKit; };
   JavaVM              = {};
   OpenDirectory       = {};
-  Quartz              = { inherit AppKit Cocoa QuartzCore QuickLook QTKit; };
+  Quartz              = { inherit AppKit Cocoa ImageCaptureCore QuartzCore QuickLook QTKit; };
   QuartzCore          = { inherit libobjc ApplicationServices CoreVideo OpenCL CoreImage Metal; };
   QuickTime           = { inherit ApplicationServices AudioUnit Carbon CoreAudio CoreServices OpenGL QuartzCore; };
 

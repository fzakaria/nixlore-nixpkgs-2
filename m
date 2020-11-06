From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/54] apple_sdk.frameworks.MapKit: Fix Headers/MKAnnotationView.h:12:9: fatal error: 'AppKit/AppKit.h' file not found
Date: Fri, 06 Nov 2020 07:45:42 +0000
Message-ID: <103002.patch.4777dc0c029f@nixpkgs.nixlore.dev>
In-Reply-To: <103002@nixpkgs.nixlore.dev>
References: <103002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103002/commits/4777dc0c029fadf2e9003ea64715e36300a136df
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index cf2854372b20..5f99a92e7803 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -74,7 +74,7 @@ with frameworks; with libs; {
   LDAP                    = [];
   LatentSemanticMapping   = [ Carbon ];
   LocalAuthentication     = [];
-  MapKit                  = [ CoreLocation ];
+  MapKit                  = [ AppKit CoreLocation ];
   MediaAccessibility      = [ CoreGraphics CoreText QuartzCore ];
   MediaPlayer             = [];
   MediaToolbox            = [ AudioToolbox AudioUnit CoreMedia ];

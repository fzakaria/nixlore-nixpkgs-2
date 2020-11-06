From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/54] apple_sdk.frameworks.AVFoundation: Fix Headers/AVAsset.h:17:9: fatal error: 'CoreMedia/CMTime.h' file not found
Date: Fri, 06 Nov 2020 07:45:49 +0000
Message-ID: <103002.patch.45b201cb3d8e@nixpkgs.nixlore.dev>
In-Reply-To: <103002@nixpkgs.nixlore.dev>
References: <103002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103002/commits/45b201cb3d8e32aea206e29fb4958d93c7cf6fbf
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 1c17a89efd72..de5d46d49fd1 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -6,7 +6,7 @@
 
 with frameworks; with libs; {
   AGL                     = [ Carbon OpenGL ];
-  AVFoundation            = [ ApplicationServices CoreGraphics ];
+  AVFoundation            = [ ApplicationServices CoreGraphics CoreMedia ];
   AVKit                   = [ AppKit ];
   Accounts                = [];
   AddressBook             = [ Carbon ];

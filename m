From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/54] apple_sdk.framework: Add Network
Date: Fri, 06 Nov 2020 07:45:58 +0000
Message-ID: <103002.patch.47be0fe08f5f@nixpkgs.nixlore.dev>
In-Reply-To: <103002@nixpkgs.nixlore.dev>
References: <103002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103002/commits/47be0fe08f5feca5c97c9f05b9ce716d7e982dc5
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index ada474dcef58..108998ccb0cd 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -83,6 +83,8 @@ with frameworks; with libs; {
   MetalKit                = [ AppKit ModelIO Metal ];
   ModelIO                 = [ ];
   NetFS                   = [];
+  # Available with SDK 10.14
+  Network                 = [];
   NetworkExtension        = [];
   NotificationCenter      = [ AppKit ];
   OSAKit                  = [ Carbon ];

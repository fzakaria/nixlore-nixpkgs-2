From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] apple_sdk.frameworks: Add NetworkExtension
Date: Sun, 01 Nov 2020 01:35:55 +0000
Message-ID: <102306.patch.52922367715f@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/52922367715fb4e6cad92662ef62dc785d3759cc
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index c8c70d2d2f4e..edace99309bd 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -83,6 +83,7 @@ with frameworks; with libs; {
   MetalKit                = { inherit ModelIO Metal; };
   ModelIO                 = {};
   NetFS                   = {};
+  NetworkExtension        = {};
   NotificationCenter      = { inherit AppKit; };
   OSAKit                  = { inherit Carbon; };
   OpenAL                  = {};

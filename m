From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/54] apple_sdk.frameworks: Add CryptoTokenKit
Date: Fri, 06 Nov 2020 07:46:04 +0000
Message-ID: <103002.patch.cdc83faf64a0@nixpkgs.nixlore.dev>
In-Reply-To: <103002@nixpkgs.nixlore.dev>
References: <103002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103002/commits/cdc83faf64a034859579769d42e4e0e66d8e69d1
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 127151bbb947..de5f84bf99d2 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -40,6 +40,7 @@ with frameworks; with libs; {
   CoreText                = [ CoreGraphics ];
   CoreVideo               = [ ApplicationServices CoreGraphics IOSurface Metal OpenGL ];
   CoreWLAN                = [ SecurityFoundation ];
+  CryptoTokenKit          = [];
   DVDPlayback             = [];
   DirectoryService        = [];
   DiscRecording           = [ CoreServices IOKit ];

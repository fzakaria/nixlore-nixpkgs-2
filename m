From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/54] apple_sdk.frameworks: Add NetworkExtension
Date: Fri, 06 Nov 2020 07:45:46 +0000
Message-ID: <103002.patch.673461d3f8e7@nixpkgs.nixlore.dev>
In-Reply-To: <103002@nixpkgs.nixlore.dev>
References: <103002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103002/commits/673461d3f8e7aa2d23b178265aa0dc9a9b564732
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 01323253db2e..f5ba593ba797 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -82,6 +82,7 @@ with frameworks; with libs; {
   MetalKit                = [ ModelIO Metal ];
   ModelIO                 = [ ];
   NetFS                   = [];
+  NetworkExtension        = [];
   NotificationCenter      = [ AppKit ];
   OSAKit                  = [ Carbon ];
   OpenAL                  = [];

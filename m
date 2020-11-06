From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/54] apple_sdk.frameworks: Add Vision
Date: Fri, 06 Nov 2020 07:46:19 +0000
Message-ID: <103002.patch.0e4133a67f32@nixpkgs.nixlore.dev>
In-Reply-To: <103002@nixpkgs.nixlore.dev>
References: <103002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103002/commits/0e4133a67f32a2b2f1c26dc1ffb5203862504e67
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index a605bcc84bb5..c5360ad68fd4 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -135,6 +135,8 @@ with frameworks; with libs; {
   UserNotifications       = [];
   VideoDecodeAcceleration = [ CoreVideo ];
   VideoToolbox            = [ CoreMedia CoreVideo ];
+  # Available with SDK 10.13
+  Vision                  = [];
   WebKit                  = [ AppKit ApplicationServices Carbon JavaScriptCore OpenGL ];
 
   # Umbrellas

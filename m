From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/54] apple_sdk.frameworks.SecurityInterface: Fix Headers/SFAuthorizationView.h:11:9: fatal error: 'Cocoa/Cocoa.h' file not found
Date: Fri, 06 Nov 2020 07:45:53 +0000
Message-ID: <103002.patch.448420364060@nixpkgs.nixlore.dev>
In-Reply-To: <103002@nixpkgs.nixlore.dev>
References: <103002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103002/commits/448420364060f334c8ff120d876bd862a56345e5
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index dceded6b41b9..053237bc0c38 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -101,7 +101,7 @@ with frameworks; with libs; {
   ScriptingBridge         = [];
   Security                = [ IOKit ];
   SecurityFoundation      = [];
-  SecurityInterface       = [ Security ];
+  SecurityInterface       = [ Cocoa Security ];
   ServiceManagement       = [ Security ];
   Social                  = [];
   # Available with SDK 10.15

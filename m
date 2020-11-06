From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/54] apple_sdk.frameworks: Add ExternalAccessory
Date: Fri, 06 Nov 2020 07:46:08 +0000
Message-ID: <103002.patch.9b23b023575e@nixpkgs.nixlore.dev>
In-Reply-To: <103002@nixpkgs.nixlore.dev>
References: <103002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103002/commits/9b23b023575e1c7dda5f5878f3e2d07d1bca2e18
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 96b9e451ccd1..77e13f6973d3 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -50,6 +50,8 @@ with frameworks; with libs; {
   DiskArbitration         = [ IOKit ];
   EventKit                = [];
   ExceptionHandling       = [];
+  # Available with SDK 10.13
+  ExternalAccessory       = [];
   FWAUserLib              = [];
   ForceFeedback           = [ IOKit ];
   Foundation              = [ libobjc CoreFoundation Security ApplicationServices SystemConfiguration ];

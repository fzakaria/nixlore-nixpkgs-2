From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] apple_sdk.frameworks: Add Intents
Date: Sun, 01 Nov 2020 01:36:18 +0000
Message-ID: <102306.patch.8e33187a86c2@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306/commits/8e33187a86c2da6408a31dc7357d19448874becb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/apple-sdk/frameworks.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
index 0bd019d83150..7b0916957300 100644
--- a/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
+++ b/pkgs/os-specific/darwin/apple-sdk/frameworks.nix
@@ -64,6 +64,7 @@ with frameworks; with libs; {
   ImageCaptureCore        = {};
   ImageIO                 = { inherit CoreGraphics; };
   InputMethodKit          = { inherit Carbon; };
+  Intents                 = { inherit CoreLocation; };
   InstallerPlugins        = {};
   InstantMessage          = {};
   JavaFrameEmbedding      = {};

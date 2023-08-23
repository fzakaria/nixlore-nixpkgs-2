From: "Pablo Ovelleiro Corral" <mail@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] streamdeck-ui: 2.0.6 -> 2.0.15
Date: Wed, 23 Aug 2023 11:54:56 +0000
Message-ID: <250965.patch.3ea0fca96e9a@nixpkgs.nixlore.dev>
In-Reply-To: <250965@nixpkgs.nixlore.dev>
References: <250965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250965/commits/3ea0fca96e9aef2d8e894c0bb4cf8e93b084a3b6
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/timothycrosley/streamdeck-ui/compare/v2.0.6...v2.0.15
---
 pkgs/applications/misc/streamdeck-ui/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/streamdeck-ui/default.nix b/pkgs/applications/misc/streamdeck-ui/default.nix
index 1c1aa80de79c8..3f74fbe155b0a 100644
--- a/pkgs/applications/misc/streamdeck-ui/default.nix
+++ b/pkgs/applications/misc/streamdeck-ui/default.nix
@@ -12,13 +12,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "streamdeck-ui";
-  version = "2.0.6";
+  version = "2.0.15";
 
   src = fetchFromGitHub {
     repo = pname;
     owner = "timothycrosley";
     rev = "v${version}";
-    sha256 = "sha256-5dk+5oefg5R68kv038gsZ2p5ixmpj/vBLBp/V7Sdos8=";
+    sha256 = "sha256-+L9OkSG1gNm7XYGTW37LvBTWxnUv1//xaqHcXu0s9gU=";
   };
 
   patches = [

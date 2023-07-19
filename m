From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems.bluefield2: remove cpu profile
Date: Wed, 19 Jul 2023 11:40:17 +0000
Message-ID: <244330.patch.e43792e88d8e@nixpkgs.nixlore.dev>
In-Reply-To: <244330@nixpkgs.nixlore.dev>
References: <244330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244330/commits/e43792e88d8ebdc5f878d9857b9ab599ff1d582c
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some software, e.g. systemd, failed to build with set cpu
profile.

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 lib/systems/platforms.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
index 0b6a9f3891da..d2e8f77bec03 100644
--- a/lib/systems/platforms.nix
+++ b/lib/systems/platforms.nix
@@ -213,7 +213,6 @@ rec {
   bluefield2 = {
     gcc = {
       arch = "armv8-a+fp+simd+crc+crypto";
-      cpu = "cortex-a72";
     };
   };
 

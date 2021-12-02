From: "Yestin L. Harrison" <yestin@ylh.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plan9port: add DarwinTools to buildInputs on darwin
Date: Thu, 02 Dec 2021 16:28:13 +0000
Message-ID: <148295.patch.aad23cbae54f@nixpkgs.nixlore.dev>
In-Reply-To: <148295@nixpkgs.nixlore.dev>
References: <148295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148295/commits/aad23cbae54f1780d2e06bcec2b01a764c965d6c
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0fd4de2ae21bc4a1a70e1d2349b64578794852fc)
---
 pkgs/tools/system/plan9port/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/system/plan9port/default.nix b/pkgs/tools/system/plan9port/default.nix
index 88c786e30b6e..d6c8833618cd 100644
--- a/pkgs/tools/system/plan9port/default.nix
+++ b/pkgs/tools/system/plan9port/default.nix
@@ -59,6 +59,7 @@ stdenv.mkDerivation {
     IOKit
     Metal
     QuartzCore
+    darwin.DarwinTools
   ]);
 
   builder = ./builder.sh;

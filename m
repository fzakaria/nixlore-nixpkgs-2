From: "Philip Wilk" <wiryfuture@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.pnpm: 8.2.0 -> 8.3.1
Date: Thu, 20 Apr 2023 20:42:01 +0000
Message-ID: <227335.patch.1285659f2cdb@nixpkgs.nixlore.dev>
In-Reply-To: <227335@nixpkgs.nixlore.dev>
References: <227335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227335/commits/1285659f2cdbfb0776aab89997d61c17f058e5bf
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
index f18d8cec849d..0f7e61dcb753 100644
--- a/pkgs/development/node-packages/node-packages.nix
+++ b/pkgs/development/node-packages/node-packages.nix
@@ -132176,10 +132176,10 @@ in
   pnpm = nodeEnv.buildNodePackage {
     name = "pnpm";
     packageName = "pnpm";
-    version = "8.2.0";
+    version = "8.3.1";
     src = fetchurl {
-      url = "https://registry.npmjs.org/pnpm/-/pnpm-8.2.0.tgz";
-      sha512 = "f2/abl6GycxLgVZQtWA2zBJKMXcv2L86HGRwJ4qnS02gVzLgtFegC25qWKFtUunCY74GUwxq2A7yGAJEyOuCYg==";
+      url = "https://registry.npmjs.org/pnpm/-/pnpm-8.3.1.tgz";
+      sha512 = "sha512-0mT2ZAv08J3nz8xUdWhRW88GE89IWgPo/xZhb6acQXK2+aCikl7kT7Bg31ZcnJqOrwYXSed68xjLd/ZoSnBR8w==";
     };
     buildInputs = globalBuildInputs;
     meta = {

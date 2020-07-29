From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cascadia-code: 2005.15 -> 2007.01
Date: Wed, 29 Jul 2020 05:39:18 +0000
Message-ID: <94147.patch.41ff49930691@nixpkgs.nixlore.dev>
In-Reply-To: <94147@nixpkgs.nixlore.dev>
References: <94147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94147/commits/41ff49930691164889c6f2fc1a61c4a9bbe0df2c
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/microsoft/cascadia-code/releases/tag/v2007.01
---
 pkgs/data/fonts/cascadia-code/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/cascadia-code/default.nix b/pkgs/data/fonts/cascadia-code/default.nix
index 16d12242c83d..0a5efb8c1d92 100644
--- a/pkgs/data/fonts/cascadia-code/default.nix
+++ b/pkgs/data/fonts/cascadia-code/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "cascadia-code";
-  version = "2005.15";
+  version = "2007.01";
 
   src = fetchzip {
-    url = "https://github.com/microsoft/cascadia-code/releases/download/v${version}/CascadiaCode_${version}.zip";
-    sha256 = "0wm8lqhgkz691w6ai6r45c7199p7bpr00rm8nz4ynafrb15fgm6v";
+    url = "https://github.com/microsoft/cascadia-code/releases/download/v${version}/CascadiaCode-${version}.zip";
+    sha256 = "0jqggqjqck0nkq301r217hv9k5xzcy6vqc4fqgdmh2d9divbja5m";
     stripRoot = false;
   };
 

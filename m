From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.blastem: 0-unstable-2026-11-25 -> 0-unstable-2026-12-09
Date: Sat, 12 Dec 2026 15:38:19 +0000
Message-ID: <601404.patch.68e5d7cca331@nixpkgs.nixlore.dev>
In-Reply-To: <601404@nixpkgs.nixlore.dev>
References: <601404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601404/commits/68e5d7cca3318be201093a4a2e02a8b6850a2764
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212153819.sVfyNp4VGKr5fSvjcP_AAH5DbQ5XgONUKvmdd97UnDY@z>

---
 pkgs/by-name/li/libretroPackages/cores/blastem.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/blastem.nix b/pkgs/by-name/li/libretroPackages/cores/blastem.nix
index da2fe502d9868..9d2b950c4545e 100644
--- a/pkgs/by-name/li/libretroPackages/cores/blastem.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/blastem.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "blastem";
-  version = "0-unstable-2026-11-25";
+  version = "0-unstable-2026-12-09";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "blastem";
-    rev = "1935a96634f89ff43ee43bcdbeb1d7257c70afdb";
-    hash = "sha256-gqqWFVLxDf8u9LwPDdGvQdlCYvINeEAFezokkw8r55Q=";
+    rev = "b910633a2564a167939891c1c66b8b8de0c6f22f";
+    hash = "sha256-jC+T7MY3TTP/g192yiGmKnWLNuWA3oqajK27dngHliw=";
   };
 
   # cpu_dsl.py generates the CPU cores at build time

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anda: 0.8.17 -> 0.8.19
Date: Mon, 14 Dec 2026 00:10:47 +0000
Message-ID: <602131.patch.bcab5f2a9d1f@nixpkgs.nixlore.dev>
In-Reply-To: <602131@nixpkgs.nixlore.dev>
References: <602131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602131/commits/bcab5f2a9d1ff5c6f141a752124dfa0e7834eae0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anda/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anda/package.nix b/pkgs/by-name/an/anda/package.nix
index eec034fb94d6..f4f2b2e922a0 100644
--- a/pkgs/by-name/an/anda/package.nix
+++ b/pkgs/by-name/an/anda/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "anda";
-  version = "0.8.17";
+  version = "0.8.19";
 
   src = fetchFromGitHub {
     owner = "FyraLabs";
     repo = "anda";
     tag = finalAttrs.version;
-    hash = "sha256-2Wo9ENTj65AVRSKJ5M7cs5TVK0NvLwra9L+AapnS/uM=";
+    hash = "sha256-j5Aryxes7fctbMhhO178BuRpc2Tf4SUmPQ8ufW/g2JI=";
   };
 
-  cargoHash = "sha256-r15Qs6pNoEG2jBw+UOqhXKnnbbAA2ST1b5ju8RY9GWY=";
+  cargoHash = "sha256-IDE8T7ZqJVeiiBCzbf72D1TNsco1gaPePIqp8tYgqSQ=";
 
   __structuredAttrs = true;
 

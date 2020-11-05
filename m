From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixUnstable: 2.4pre20201102_550e11f -> 2.4pre20201105_cdc840d
Date: Thu, 05 Nov 2020 14:28:57 +0000
Message-ID: <102932.patch.a6c21163c5c8@nixpkgs.nixlore.dev>
In-Reply-To: <102932@nixpkgs.nixlore.dev>
References: <102932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102932/commits/a6c21163c5c81399557ae826792c6635c01962fa
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 2762a3df7381..edca8d3bf83d 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -199,13 +199,13 @@ in rec {
 
   nixUnstable = lib.lowPrio (callPackage common rec {
     name = "nix-2.4${suffix}";
-    suffix = "pre20201102_550e11f";
+    suffix = "pre20201105_cdc840d";
 
     src = fetchFromGitHub {
       owner = "NixOS";
       repo = "nix";
-      rev = "550e11f077ae508abde5a33998a9d4029880e7b2";
-      sha256 = "186grfxsfqg7r92wgwbma66xc7p3iywn43ff7s59m4g6bvb0qgcl";
+      rev = "cdc840d60be6a9082de6d2a845d393e0fb2f1475";
+      sha256 = "0jgfmrwln2drgwfrhkyr8xksg3i0cx0hl8262jys8kgpg1jxw59x";
     };
 
     inherit storeDir stateDir confDir boehmgc;

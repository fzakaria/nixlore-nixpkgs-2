From: "GeopJr" <evan@geopjr.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shards_0_17: 0.17.2 -> 0.17.3
Date: Mon, 17 Apr 2023 01:04:43 +0000
Message-ID: <226561.patch.9d7a0555aa8d@nixpkgs.nixlore.dev>
In-Reply-To: <226561@nixpkgs.nixlore.dev>
References: <226561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226561/commits/9d7a0555aa8d8a993b01018ab08fc1e34c527408
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/shards/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/shards/default.nix b/pkgs/development/tools/build-managers/shards/default.nix
index 5fc102546a22..a7ba17b24b11 100644
--- a/pkgs/development/tools/build-managers/shards/default.nix
+++ b/pkgs/development/tools/build-managers/shards/default.nix
@@ -37,8 +37,8 @@ let
 in
 rec {
   shards_0_17 = generic {
-    version = "0.17.2";
-    hash = "sha256-2HpoMgyi8jnWYiBHscECYiaRu2g0mAH+dCY1t5m/l1s=";
+    version = "0.17.3";
+    hash = "sha256-vgcMB/vp685YwYI9XtJ5cTEjdnYaZY9aOMUnJBJaQoU=";
   };
 
   shards = shards_0_17;

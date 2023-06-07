From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixVersions.nix_2_16: 2.16.0 -> 2.16.1
Date: Wed, 07 Jun 2023 10:42:03 +0000
Message-ID: <236430.patch.c77160a29359@nixpkgs.nixlore.dev>
In-Reply-To: <236430@nixpkgs.nixlore.dev>
References: <236430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236430/commits/c77160a29359bdc7282e2bf33dbca2961b285f2f
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nix/releases/tag/2.16.1
(cherry picked from commit 03972059c325fe3783c812043b45025cfa10ba6b)
---
 pkgs/tools/package-management/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index fe961aabf713..407c3c7601de 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -183,8 +183,8 @@ in lib.makeExtensible (self: {
   };
 
   nix_2_16 = common {
-    version = "2.16.0";
-    hash = "sha256-KjcQkI2HgbP7KOlHxb2DvyHISQXo2OExvvjqTyK7P0o=";
+    version = "2.16.1";
+    hash = "sha256-/XCWa2osNFIpPC5MkxlX6qTZf/DaTLwS3LWN0SRFiuU=";
   };
 
   # The minimum Nix version supported by Nixpkgs

From: "Andrew Brooks" <andrewgrantbrooks@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] dockerTools: use more familiar terminology to describe test image
Date: Sat, 04 Feb 2023 00:00:44 +0000
Message-ID: <214438.patch.c66cabe33ea1@nixpkgs.nixlore.dev>
In-Reply-To: <214438@nixpkgs.nixlore.dev>
References: <214438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214438/commits/c66cabe33ea1f969ef9562feeef0a015b83a60b1
X-GitHub-Login: agbrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 nixos/tests/docker-tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
index 09741858c82e..06100f9d7842 100644
--- a/nixos/tests/docker-tools.nix
+++ b/nixos/tests/docker-tools.nix
@@ -3,7 +3,7 @@
 import ./make-test-python.nix ({ pkgs, ... }:
 let
   # nixpkgs#214434: dockerTools.buildImage fails to unpack base images
-  # containing duplicate rootfs diffs when those duplicate tarballs
+  # containing duplicate layers when those duplicate tarballs
   # appear under the manifest's 'Layers'. Docker can generate images
   # like this even though dockerTools does not.
   repeatedLayerTestImage =

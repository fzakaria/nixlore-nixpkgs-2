From: "Andrew Brooks" <andrewgrantbrooks@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] dockerTools: use more familiar terminology to describe test image
Date: Wed, 08 Mar 2023 17:56:04 +0000
Message-ID: <220179.patch.9d1fbb0208ce@nixpkgs.nixlore.dev>
In-Reply-To: <220179@nixpkgs.nixlore.dev>
References: <220179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220179/commits/9d1fbb0208ce5470e5d849f480aa89db08234439
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
(cherry picked from commit c66cabe33ea1f969ef9562feeef0a015b83a60b1)
---
 nixos/tests/docker-tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
index 48c13588e165..3c299e486d86 100644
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

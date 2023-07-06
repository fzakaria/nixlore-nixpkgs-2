From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/nixos-test-driver/busybox: Improve name
Date: Thu, 06 Jul 2023 15:19:54 +0000
Message-ID: <241949.patch.9d70dfd612b8@nixpkgs.nixlore.dev>
In-Reply-To: <241949@nixpkgs.nixlore.dev>
References: <241949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241949/commits/9d70dfd612b811f9d18b57e159c9c469b7408850
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/tests/nixos-test-driver/busybox.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/nixos-test-driver/busybox.nix b/nixos/tests/nixos-test-driver/busybox.nix
index 6d8fdb005495..426f4494436e 100644
--- a/nixos/tests/nixos-test-driver/busybox.nix
+++ b/nixos/tests/nixos-test-driver/busybox.nix
@@ -1,5 +1,5 @@
 {
-  name = "Test for NixOS/nixpkgs#241938";
+  name = "Test that basic tests work when busybox is installed";
 
   nodes = {
     machine = ({ pkgs, ... }: {

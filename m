From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos/tests/lvm2/vdo: fix machine name
Date: Fri, 14 Jan 2022 04:26:59 +0000
Message-ID: <154981.patch.c532fcdd96bf@nixpkgs.nixlore.dev>
In-Reply-To: <154981@nixpkgs.nixlore.dev>
References: <154981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154981/commits/c532fcdd96bf74dd1ed3864d41b367c227f0d978
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lvm2/vdo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/lvm2/vdo.nix b/nixos/tests/lvm2/vdo.nix
index 49548d895ca0..5b014c2f7222 100644
--- a/nixos/tests/lvm2/vdo.nix
+++ b/nixos/tests/lvm2/vdo.nix
@@ -1,6 +1,6 @@
 { kernelPackages ? null }:
 import ../make-test-python.nix ({ pkgs, ... }: {
-  name = "lvm2-thinpool";
+  name = "lvm2-vdo";
   meta.maintainers = with pkgs.lib.maintainers; [ ajs124 ];
 
   nodes.machine = { pkgs, lib, ... }: {

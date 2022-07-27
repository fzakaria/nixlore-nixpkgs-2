From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.kea: set name
Date: Wed, 27 Jul 2022 21:34:00 +0000
Message-ID: <183154.patch.14ad19fedab9@nixpkgs.nixlore.dev>
In-Reply-To: <183154@nixpkgs.nixlore.dev>
References: <183154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183154/commits/14ad19fedab986485590b21f7c068db085c3f653
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kea.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/kea.nix b/nixos/tests/kea.nix
index 6b345893108f..b1d5894cc7cd 100644
--- a/nixos/tests/kea.nix
+++ b/nixos/tests/kea.nix
@@ -1,6 +1,8 @@
 import ./make-test-python.nix ({ pkgs, lib, ...}: {
   meta.maintainers = with lib.maintainers; [ hexa ];
 
+  name = "kea";
+
   nodes = {
     router = { config, pkgs, ... }: {
       virtualisation.vlans = [ 1 ];

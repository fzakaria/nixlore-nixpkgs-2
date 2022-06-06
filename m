From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/35] nixos/tests: Add names
Date: Mon, 06 Jun 2022 14:17:14 +0000
Message-ID: <176557.patch.543975435487@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557/commits/54397543548771994b0cc4d59789acbd2c0302c2
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kea.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/kea.nix b/nixos/tests/kea.nix
index b1d5894cc7cd..a290dedfb8ea 100644
--- a/nixos/tests/kea.nix
+++ b/nixos/tests/kea.nix
@@ -1,4 +1,5 @@
 import ./make-test-python.nix ({ pkgs, lib, ...}: {
+  name = "kea";
   meta.maintainers = with lib.maintainers; [ hexa ];
 
   name = "kea";

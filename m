From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/tests/kubo: add Luflosi as maintainer
Date: Sat, 15 Apr 2023 14:06:59 +0000
Message-ID: <226288.patch.62bff9ab15f7@nixpkgs.nixlore.dev>
In-Reply-To: <226288@nixpkgs.nixlore.dev>
References: <226288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226288/commits/62bff9ab15f7c23f7db90664c53d13b080bf34b1
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kubo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/kubo.nix b/nixos/tests/kubo.nix
index 3ea7c894ab3a..4f6bc0ef1cfa 100644
--- a/nixos/tests/kubo.nix
+++ b/nixos/tests/kubo.nix
@@ -1,7 +1,7 @@
 import ./make-test-python.nix ({ pkgs, ...} : {
   name = "kubo";
   meta = with pkgs.lib.maintainers; {
-    maintainers = [ mguentner ];
+    maintainers = [ mguentner Luflosi ];
   };
 
   nodes.machine = { ... }: {

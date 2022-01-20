From: "ivanbrennan" <ivan.brennan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.xmonad: add ivanbrennan to maintainers
Date: Thu, 20 Jan 2022 15:06:33 +0000
Message-ID: <155894.patch.8a1d379992a5@nixpkgs.nixlore.dev>
In-Reply-To: <155894@nixpkgs.nixlore.dev>
References: <155894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155894/commits/8a1d379992a58edc9453d10649601c6cc7fdad6c
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/xmonad.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/xmonad.nix b/nixos/tests/xmonad.nix
index eb2e0563d7c3..a2fb38e53bd1 100644
--- a/nixos/tests/xmonad.nix
+++ b/nixos/tests/xmonad.nix
@@ -52,7 +52,7 @@ let
 in {
   name = "xmonad";
   meta = with pkgs.lib.maintainers; {
-    maintainers = [ nequissimus ];
+    maintainers = [ nequissimus ivanbrennan ];
   };
 
   machine = { pkgs, ... }: {

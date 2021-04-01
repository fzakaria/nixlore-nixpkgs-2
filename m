From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests/croc: remove stdenv.lib
Date: Thu, 01 Apr 2021 19:28:03 +0000
Message-ID: <118279.patch.1dcbed50e334@nixpkgs.nixlore.dev>
In-Reply-To: <118279@nixpkgs.nixlore.dev>
References: <118279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118279/commits/1dcbed50e3347fbd0ebb0ad0c8f045353d95fde0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/croc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/croc.nix b/nixos/tests/croc.nix
index c1b6fc7232d7..75a8fc991d47 100644
--- a/nixos/tests/croc.nix
+++ b/nixos/tests/croc.nix
@@ -6,7 +6,7 @@ let
   pass = pkgs.writeText "pass" "PassRelay";
 in {
   name = "croc";
-  meta = with pkgs.stdenv.lib.maintainers; {
+  meta = with pkgs.lib.maintainers; {
     maintainers = [ hax404 julm ];
   };
 

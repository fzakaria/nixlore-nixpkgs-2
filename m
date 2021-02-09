From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] power-profiles-daemon: pkgs.stdenv.lib -> pkgs.lib
Date: Tue, 09 Feb 2021 11:25:37 +0000
Message-ID: <112507.patch.e605e6205fda@nixpkgs.nixlore.dev>
In-Reply-To: <112507@nixpkgs.nixlore.dev>
References: <112507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112507/commits/e605e6205fda7ec0e5e39ba7b405dca3ad1750da
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/power-profiles-daemon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/power-profiles-daemon.nix b/nixos/tests/power-profiles-daemon.nix
index 422008316f07..e073677bee9d 100644
--- a/nixos/tests/power-profiles-daemon.nix
+++ b/nixos/tests/power-profiles-daemon.nix
@@ -2,7 +2,7 @@ import ./make-test-python.nix ({ pkgs, ... }:
 
 {
   name = "power-profiles-daemon";
-  meta = with pkgs.stdenv.lib.maintainers; {
+  meta = with pkgs.lib.maintainers; {
     maintainers = [ mvnetbiz ];
   };
   machine = { pkgs, ... }: {

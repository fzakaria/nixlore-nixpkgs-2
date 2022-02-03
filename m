From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixosTests.sway: format with nixpkgs-fmt
Date: Thu, 03 Feb 2022 19:40:20 +0000
Message-ID: <158027.patch.aca22fb1246b@nixpkgs.nixlore.dev>
In-Reply-To: <158027@nixpkgs.nixlore.dev>
References: <158027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158027/commits/aca22fb1246b5043a8f9ed606efa8885a71e320f
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/sway.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
index 43b8c8473042..2a35136331b7 100644
--- a/nixos/tests/sway.nix
+++ b/nixos/tests/sway.nix
@@ -1,6 +1,4 @@
-import ./make-test-python.nix ({ pkgs, lib, ... }:
-
-{
+import ./make-test-python.nix ({ pkgs, lib, ... }: {
   name = "sway";
   meta = {
     maintainers = with lib.maintainers; [ primeos synthetica ];

From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.apparmor: fix after 5252e855952c555469f081306584dd8a12959ded
Date: Wed, 31 May 2023 10:13:11 +0000
Message-ID: <235171.patch.e4ad98e2ca1c@nixpkgs.nixlore.dev>
In-Reply-To: <235171@nixpkgs.nixlore.dev>
References: <235171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235171/commits/e4ad98e2ca1caeac4e955e4c11f8af2c8f9babb6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2d63374a2911bebbd35f19a0af8aa75615234c23)
---
 nixos/tests/apparmor.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/apparmor.nix b/nixos/tests/apparmor.nix
index 99a5cd558eb0..8b81c0c841d4 100644
--- a/nixos/tests/apparmor.nix
+++ b/nixos/tests/apparmor.nix
@@ -1,4 +1,4 @@
-import ./make-test-python.nix ({ pkgs, ... } : {
+import ./make-test-python.nix ({ pkgs, lib, ... } : {
   name = "apparmor";
   meta.maintainers = with lib.maintainers; [ julm ];
 

From: "Florian Engel" <engelflorian@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] Remove unused variable
Date: Sun, 30 Apr 2023 09:11:54 +0000
Message-ID: <229085.patch.2df3a78a94fb@nixpkgs.nixlore.dev>
In-Reply-To: <229085@nixpkgs.nixlore.dev>
References: <229085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229085/commits/2df3a78a94fb326b3eaf99fd84093e8541e972c0
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/flake-auto-upgrade.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/flake-auto-upgrade.nix b/nixos/tests/flake-auto-upgrade.nix
index 026ac73f6bf0..12d80fe7b047 100644
--- a/nixos/tests/flake-auto-upgrade.nix
+++ b/nixos/tests/flake-auto-upgrade.nix
@@ -4,7 +4,6 @@ import ./make-test-python.nix ({ lib, pkgs, ... }:
     inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
     inherit (lib) getExe;
 
-    aliceProjectName = "project";
     alicePassword = "password";
     aliceUsername = "alice";
     repohome = "/var/www/git/";

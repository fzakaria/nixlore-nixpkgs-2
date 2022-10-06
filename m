From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update nixos/tests/restic.nix
Date: Thu, 06 Oct 2022 14:04:07 +0000
Message-ID: <194755.patch.6ed53485c6dd@nixpkgs.nixlore.dev>
In-Reply-To: <194755@nixpkgs.nixlore.dev>
References: <194755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194755/commits/6ed53485c6dd8e0aba88dd4cf796a21e7a711f96
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d87db50c5e65beed3010db62e491391fdc2827a8)
---
 nixos/tests/restic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/restic.nix b/nixos/tests/restic.nix
index d5e06756c2c6..75fffe9d9a84 100644
--- a/nixos/tests/restic.nix
+++ b/nixos/tests/restic.nix
@@ -67,7 +67,7 @@ import ./make-test-python.nix (
               inherit repository passwordFile paths;
               package = pkgs.writeShellScriptBin "restic" ''
                 echo "$@" >> /tmp/fake-restic.log;
-                '';
+              '';
             };
           };
 

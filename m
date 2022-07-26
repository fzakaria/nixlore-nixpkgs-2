From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update nixos/tests/restic.nix
Date: Tue, 26 Jul 2022 22:20:54 +0000
Message-ID: <183028.patch.d87db50c5e65@nixpkgs.nixlore.dev>
In-Reply-To: <183028@nixpkgs.nixlore.dev>
References: <183028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183028/commits/d87db50c5e65beed3010db62e491391fdc2827a8
X-GitHub-Login: alan-strohm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 

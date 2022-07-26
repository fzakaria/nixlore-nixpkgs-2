From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update nixos/modules/services/backup/restic.nix
Date: Tue, 26 Jul 2022 22:20:53 +0000
Message-ID: <183028.patch.dfa3f7e414be@nixpkgs.nixlore.dev>
In-Reply-To: <183028@nixpkgs.nixlore.dev>
References: <183028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183028/commits/dfa3f7e414bea889a09ed033ef7cef30741d255e
X-GitHub-Login: alan-strohm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index d41cf91c2ded..a0de1124c661 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -224,10 +224,12 @@ in
         };
 
         package = mkOption {
+          type = types.package;
           default = pkgs.restic;
           defaultText = literalExpression "pkgs.restic";
-          type = types.package;
-          description = "Restic package to use.";
+          description = ''
+            Restic package to use.
+          '';
         };
       };
     }));

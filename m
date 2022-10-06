From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update nixos/modules/services/backup/restic.nix
Date: Thu, 06 Oct 2022 14:04:06 +0000
Message-ID: <194755.patch.88dc88b11316@nixpkgs.nixlore.dev>
In-Reply-To: <194755@nixpkgs.nixlore.dev>
References: <194755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194755/commits/88dc88b113162efcdabd7615dab8d9366c1e2029
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dfa3f7e414bea889a09ed033ef7cef30741d255e)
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

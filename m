From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] Missing Semicolon
Date: Fri, 24 Jul 2020 16:25:54 +0000
Message-ID: <93777.patch.2a5bedbf0161@nixpkgs.nixlore.dev>
In-Reply-To: <93777@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777/commits/2a5bedbf016157115ec178f6765265d64ee815ba
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/matrix-corporal.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/matrix-corporal.nix b/nixos/modules/services/misc/matrix-corporal.nix
index 1207b911f032..633f78c10ae8 100644
--- a/nixos/modules/services/misc/matrix-corporal.nix
+++ b/nixos/modules/services/misc/matrix-corporal.nix
@@ -96,7 +96,7 @@ in
             type = lib.types.str;
             default = "static_file";
           };
-        }
+        };
 
         options.Misc.Debug = lib.mkOption {
           type = lib.types.bool;
@@ -106,7 +106,6 @@ in
       };
     };
   };
-
   config = lib.mkIf cfg.enable {
     systemd.services.matrix-corporal = {
       wantedBy = [ "multi-user.target" ];

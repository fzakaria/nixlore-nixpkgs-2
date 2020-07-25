From: "Noah Hendrickson" <nhendrickson@backtrace.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] More styling fixes per review.
Date: Sat, 25 Jul 2020 18:06:19 +0000
Message-ID: <93836.patch.e9639ac40004@nixpkgs.nixlore.dev>
In-Reply-To: <93836@nixpkgs.nixlore.dev>
References: <93836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93836/commits/e9639ac40004b7af53f1dc1dba3d851277751439
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/teleport.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
index 2f402587bb4b..0de80768c465 100644
--- a/nixos/modules/services/networking/teleport.nix
+++ b/nixos/modules/services/networking/teleport.nix
@@ -68,7 +68,7 @@ in
           ExecStart = "${pkgs.teleport}/bin/teleport start ${cmdlineArgs}" --pid-file=/run/teleport.pid;
           ExecReload = "/run/current-system/sw/bin/kill -HUP $MAINPID";
           PIDFile = "run/teleport.pid";
-          Restart  = "on-failure";
+          Restart = "on-failure";
           WorkingDirectory = ${cfg.dataDir};
         };
       };

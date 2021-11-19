From: "Cheng Shao" <astrohavoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] NixOS auto upgrade: add openssh to path
Date: Fri, 19 Nov 2021 13:06:57 +0000
Message-ID: <146626.patch.4cd015e65e1f@nixpkgs.nixlore.dev>
In-Reply-To: <146626@nixpkgs.nixlore.dev>
References: <146626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146626/commits/4cd015e65e1f89d5692f00749d59258f58bcb74a
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index b19b688a1fb8..b931b27ad817 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -139,6 +139,7 @@ in {
         gzip
         gitMinimal
         config.nix.package.out
+        config.programs.ssh.package
       ];
 
       script = let

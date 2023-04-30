From: "Florian Engel" <engelflorian@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] Make persistent default false
Date: Sun, 30 Apr 2023 09:11:46 +0000
Message-ID: <229085.patch.df7d4800d407@nixpkgs.nixlore.dev>
In-Reply-To: <229085@nixpkgs.nixlore.dev>
References: <229085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229085/commits/df7d4800d4077e6b011d9620acffb16cc84db030
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/flake-auto-upgrade.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/flake-auto-upgrade.nix b/nixos/modules/tasks/flake-auto-upgrade.nix
index 0bff3c6eb0ef..72b85c8b6ceb 100644
--- a/nixos/modules/tasks/flake-auto-upgrade.nix
+++ b/nixos/modules/tasks/flake-auto-upgrade.nix
@@ -262,9 +262,9 @@ in {
             };
 
             persistent = mkOption {
-              default = true;
+              default = false;
               type = types.bool;
-              example = false;
+              example = true;
               description = lib.mdDoc ''
                 Takes a boolean argument. If true, the time when the service
                 unit was last triggered is stored on disk. When the timer is

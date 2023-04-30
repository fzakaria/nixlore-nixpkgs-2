From: "Florian Engel" <engelflorian@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] Update description
Date: Sun, 30 Apr 2023 09:11:52 +0000
Message-ID: <229085.patch.189a8e419049@nixpkgs.nixlore.dev>
In-Reply-To: <229085@nixpkgs.nixlore.dev>
References: <229085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229085/commits/189a8e419049ce674b6d67e80da88c61cbaa52cc
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/flake-auto-upgrade.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/tasks/flake-auto-upgrade.nix b/nixos/modules/tasks/flake-auto-upgrade.nix
index 040ae59aff30..3bf30c332cfd 100644
--- a/nixos/modules/tasks/flake-auto-upgrade.nix
+++ b/nixos/modules/tasks/flake-auto-upgrade.nix
@@ -117,10 +117,7 @@ in {
 
     services.flakeAutoUpgrade = mkOption {
 
-      description = ''
-        This add an systemd service NAME,
-        which automatically updates an flake and builds it
-      '';
+      description = "Enables a systemd timer to automatically update a flake and build it.";
       default = { };
       type = types.attrsOf (types.submodule (
 

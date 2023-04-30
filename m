From: "Florian Engel" <engelflorian@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] Uppercase type
Date: Sun, 30 Apr 2023 09:11:47 +0000
Message-ID: <229085.patch.601c39de839f@nixpkgs.nixlore.dev>
In-Reply-To: <229085@nixpkgs.nixlore.dev>
References: <229085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229085/commits/601c39de839f67b54f9703c1d934d66894d9d182
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/flake-auto-upgrade.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/flake-auto-upgrade.nix b/nixos/modules/tasks/flake-auto-upgrade.nix
index 72b85c8b6ceb..d21d8a3fda7f 100644
--- a/nixos/modules/tasks/flake-auto-upgrade.nix
+++ b/nixos/modules/tasks/flake-auto-upgrade.nix
@@ -51,7 +51,7 @@ let
       ];
       serviceConfig = mkMerge [
         {
-          type = "oneshot";
+          Type = "oneshot";
           CapabilityBoundingSet = "";
           LockPersonality = true;
           ProtectHostname = true;

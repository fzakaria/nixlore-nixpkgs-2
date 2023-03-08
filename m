From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/syncplay: nixpkgs-fmt
Date: Wed, 08 Mar 2023 03:45:26 +0000
Message-ID: <220096.patch.b7e87fd19c23@nixpkgs.nixlore.dev>
In-Reply-To: <220096@nixpkgs.nixlore.dev>
References: <220096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220096/commits/b7e87fd19c2311380f5b4d272bde297a7592fcbe
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: benaryorg <binary@benary.org>
---
 nixos/modules/services/networking/syncplay.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/syncplay.nix b/nixos/modules/services/networking/syncplay.nix
index d1f0535dd0b2..73e1460fa678 100644
--- a/nixos/modules/services/networking/syncplay.nix
+++ b/nixos/modules/services/networking/syncplay.nix
@@ -106,8 +106,8 @@ in
     ];
     systemd.services.syncplay = {
       description = "Syncplay Service";
-      wantedBy    = [ "multi-user.target" ];
-      after       = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
 
       serviceConfig = {
         User = cfg.user;

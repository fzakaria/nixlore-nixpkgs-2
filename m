From: "Jonas Chevalier" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update nixos/modules/services/monitoring/netdata.nix
Date: Thu, 27 Apr 2023 08:32:17 +0000
Message-ID: <228479.patch.14793fac6c17@nixpkgs.nixlore.dev>
In-Reply-To: <228479@nixpkgs.nixlore.dev>
References: <228479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228479/commits/14793fac6c173e111d9be6a21135d59bf805b1c4
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ryan Lahfa <masterancpp@gmail.com>
---
 nixos/modules/services/monitoring/netdata.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 60dfcb769350..b60ec85e7deb 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -159,7 +159,7 @@ in {
         '';
       };
 
-      claim_token_file = mkOption {
+      claimTokenFile = mkOption {
         type = types.nullOr types.path;
         default = null;
         description = lib.mdDoc ''

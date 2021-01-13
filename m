From: "ilian" <ilian@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openldap: fix typo in maintainers
Date: Wed, 13 Jan 2021 18:23:02 +0000
Message-ID: <109303.patch.52a6cc02c5fc@nixpkgs.nixlore.dev>
In-Reply-To: <109303@nixpkgs.nixlore.dev>
References: <109303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109303/commits/52a6cc02c5fc308c0a034d3a484b8ca45de3f8fd
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/openldap.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/openldap.nix b/nixos/modules/services/databases/openldap.nix
index 94a5c573768b..f0efc659cff7 100644
--- a/nixos/modules/services/databases/openldap.nix
+++ b/nixos/modules/services/databases/openldap.nix
@@ -244,7 +244,7 @@ in {
     };
   };
 
-  meta.maintainers = with lib.maintainters; [ mic92 kwohlfahrt ];
+  meta.maintainers = with lib.maintainers; [ mic92 kwohlfahrt ];
 
   config = mkIf cfg.enable {
     assertions = map (opt: {

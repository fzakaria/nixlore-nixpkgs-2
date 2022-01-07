From: "Yurii Matsiuk" <24990891+ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update nixos/modules/services/networking/teleport.nix
Date: Fri, 07 Jan 2022 10:29:02 +0000
Message-ID: <153825.patch.0806c2602a21@nixpkgs.nixlore.dev>
In-Reply-To: <153825@nixpkgs.nixlore.dev>
References: <153825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153825/commits/0806c2602a21a7450e614618725ce5ab12502c61
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: pennae <82953136+pennae@users.noreply.github.com>
---
 nixos/modules/services/networking/teleport.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
index d5f44f5a7823..454791621800 100644
--- a/nixos/modules/services/networking/teleport.nix
+++ b/nixos/modules/services/networking/teleport.nix
@@ -22,6 +22,7 @@ in
               auth_token = "60bdc117-8ff4-478d-95e4-9914597847eb";
               auth_servers = [ "192.168.1.1:3025" ];
               log.severity = "DEBUG";
+            };
             ssh_service = {
               enabled = true;
               labels = {

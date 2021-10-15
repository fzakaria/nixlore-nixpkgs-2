From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/unbound: add stateDir type
Date: Fri, 15 Oct 2021 08:38:11 +0000
Message-ID: <141730.patch.fc4e1f5f6baf@nixpkgs.nixlore.dev>
In-Reply-To: <141730@nixpkgs.nixlore.dev>
References: <141730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141730/commits/fc4e1f5f6baf516af8597970e634001423ce17aa
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/unbound.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
index f6e963490924..34ed4e6fa031 100644
--- a/nixos/modules/services/networking/unbound.nix
+++ b/nixos/modules/services/networking/unbound.nix
@@ -62,6 +62,7 @@ in {
       };
 
       stateDir = mkOption {
+        type = types.str;
         default = "/var/lib/unbound";
         description = "Directory holding all state for unbound to run.";
       };

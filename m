From: "Stijn DW" <stekke@airmail.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/factorio: Don't open firewall ports by default
Date: Sat, 14 Nov 2020 16:53:17 +0000
Message-ID: <103821.patch.736d5e4be3be@nixpkgs.nixlore.dev>
In-Reply-To: <103821@nixpkgs.nixlore.dev>
References: <103821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103821/commits/736d5e4be3be02cbb1f5d55e901cece7ebc049fa
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/games/factorio.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
index 7962a4c3baf9..73099ae33634 100644
--- a/nixos/modules/services/games/factorio.nix
+++ b/nixos/modules/services/games/factorio.nix
@@ -53,7 +53,7 @@ in
       };
       openFirewall = mkOption {
         type = types.bool;
-        default = true;
+        default = false;
         description = ''
           Whether to automatically open the specified UDP port in the firewall.
         '';

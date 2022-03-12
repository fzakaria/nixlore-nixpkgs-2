From: "Heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Removed trailing whitespaces
Date: Sat, 12 Mar 2022 16:11:18 +0000
Message-ID: <163862.patch.7ae305bd174e@nixpkgs.nixlore.dev>
In-Reply-To: <163862@nixpkgs.nixlore.dev>
References: <163862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163862/commits/7ae305bd174e5080b3ec2dd8368dcb2e57f4e97f
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pounce.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/pounce.nix b/nixos/modules/services/networking/pounce.nix
index 68056d63e3ef..6049cb184e86 100644
--- a/nixos/modules/services/networking/pounce.nix
+++ b/nixos/modules/services/networking/pounce.nix
@@ -17,7 +17,7 @@ let
     port = ${toString cfg.ircHostPort}
     user = ${cfg.ircUser}
     nick = ${cfg.ircNick}
-    ${optionalString (cfg.certFP != null) "client-cert = "+cfg.certFP+"\nsasl-external"} 
+    ${optionalString (cfg.certFP != null) "client-cert = "+cfg.certFP+"\nsasl-external"}
     ${optionalString (cfg.ircPass != "") "pass = "+cfg.ircPass}
     ${cfg.extraConfig}
   '';

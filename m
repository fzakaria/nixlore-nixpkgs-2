From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] slipstream: remove platforms
Date: Tue, 13 Jun 2023 23:17:18 +0000
Message-ID: <237651.patch.eb65a8b165e6@nixpkgs.nixlore.dev>
In-Reply-To: <237651@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651/commits/eb65a8b165e6e3cbbd78f541f638ef29baf014e0
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

don't set platforms for a java app
---
 pkgs/tools/games/slipstream/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/games/slipstream/default.nix b/pkgs/tools/games/slipstream/default.nix
index fd805958e796..08ac1869996b 100644
--- a/pkgs/tools/games/slipstream/default.nix
+++ b/pkgs/tools/games/slipstream/default.nix
@@ -36,6 +36,5 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Vhati/Slipstream-Mod-Manager";
     license = licenses.gpl2;
     maintainers = with maintainers; [ mib ];
-    platforms = [ "x86_64-linux" ];
   };
 }

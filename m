From: "Tris Emmy Wilson" <tris@tris.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polymc: mark knownVulnerabilities OVE-20221017-0001
Date: Mon, 17 Oct 2022 22:13:36 +0000
Message-ID: <196481.patch.a772595d2b2e@nixpkgs.nixlore.dev>
In-Reply-To: <196481@nixpkgs.nixlore.dev>
References: <196481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196481/commits/a772595d2b2e5432cc972f669852fe0770a0378b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see #196460, https://xeiaso.net/blog/OVE-20221017-0001

(cherry picked from commit 9d27de8105d5f9493695711a574542bc051ae005)
---
 pkgs/games/polymc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/polymc/default.nix b/pkgs/games/polymc/default.nix
index 4bb749db59f0..862affd747b4 100644
--- a/pkgs/games/polymc/default.nix
+++ b/pkgs/games/polymc/default.nix
@@ -75,5 +75,6 @@ mkDerivation rec {
     changelog = "https://github.com/PolyMC/PolyMC/releases/tag/${version}";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ cleverca22 starcraft66 ];
+    knownVulnerabilities = [ "OVE-20221017-0001" ];
   };
 }

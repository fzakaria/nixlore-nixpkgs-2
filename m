From: "Tris Emmy Wilson" <tris@tris.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polymc: mark knownVulnerabilities OVE-20221017-0001
Date: Mon, 17 Oct 2022 21:50:49 +0000
Message-ID: <196476.patch.9d27de8105d5@nixpkgs.nixlore.dev>
In-Reply-To: <196476@nixpkgs.nixlore.dev>
References: <196476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196476/commits/9d27de8105d5f9493695711a574542bc051ae005
X-GitHub-Login: an-empty-string
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see #196460, https://xeiaso.net/blog/OVE-20221017-0001
---
 pkgs/games/polymc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/polymc/default.nix b/pkgs/games/polymc/default.nix
index 1a98ca796010..53c1647aa990 100644
--- a/pkgs/games/polymc/default.nix
+++ b/pkgs/games/polymc/default.nix
@@ -71,5 +71,6 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/PolyMC/PolyMC/releases/tag/${version}";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ cleverca22 starcraft66 ];
+    knownVulnerabilities = [ "OVE-20221017-0001" ];
   };
 }

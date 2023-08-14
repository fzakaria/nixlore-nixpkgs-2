From: "arcnmx" <git@git.arcn.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tailscale: meta.mainProgram
Date: Mon, 14 Aug 2023 17:54:36 +0000
Message-ID: <249168.patch.f53d2faa8670@nixpkgs.nixlore.dev>
In-Reply-To: <249168@nixpkgs.nixlore.dev>
References: <249168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249168/commits/f53d2faa867089c9220c21e0991972db94d21bbc
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #246386
---
 pkgs/servers/tailscale/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
index c4f700cf40ae..05a6180fa9cd 100644
--- a/pkgs/servers/tailscale/default.nix
+++ b/pkgs/servers/tailscale/default.nix
@@ -42,6 +42,7 @@ buildGoModule {
     homepage = "https://tailscale.com";
     description = "The node agent for Tailscale, a mesh VPN built on WireGuard";
     license = licenses.bsd3;
+    mainProgram = "tailscale";
     maintainers = with maintainers; [ danderson mbaillie twitchyliquid64 jk ];
   };
 }

From: "Nikola Knezevic" <nikola.knezevic@imc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Remove knl as maintainer for oauth2_proxy
Date: Mon, 28 Jun 2021 07:23:06 +0000
Message-ID: <128483.patch.2ad5b821eebf@nixpkgs.nixlore.dev>
In-Reply-To: <128483@nixpkgs.nixlore.dev>
References: <128483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128483/commits/2ad5b821eebfefe398756c4ffdabff83fbcdf575
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use oauth2_proxy and I'm not involved with Nix at work anymore,
so removing myself from the list of maintainers.
---
 pkgs/servers/oauth2-proxy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/oauth2-proxy/default.nix b/pkgs/servers/oauth2-proxy/default.nix
index fe4335a74114..dfbdf6aabaf3 100644
--- a/pkgs/servers/oauth2-proxy/default.nix
+++ b/pkgs/servers/oauth2-proxy/default.nix
@@ -20,6 +20,6 @@ buildGoModule rec {
     description = "A reverse proxy that provides authentication with Google, Github, or other providers";
     homepage = "https://github.com/oauth2-proxy/oauth2-proxy/";
     license = licenses.mit;
-    maintainers = with maintainers; teams.serokell.members ++ [ knl ];
+    maintainers = maintainers.teams.serokell.members;
   };
 }

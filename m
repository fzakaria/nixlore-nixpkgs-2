From: =?utf-8?q?Nikola_Kne=C5=BEevi=C4=87?= <nikola@knezevic.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/servers/oauth2-proxy/default.nix
Date: Mon, 28 Jun 2021 07:23:07 +0000
Message-ID: <128483.patch.3a637a881e86@nixpkgs.nixlore.dev>
In-Reply-To: <128483@nixpkgs.nixlore.dev>
References: <128483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128483/commits/3a637a881e865e21eccdbde8019f4399012821b0
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: fortune <lythe1107@gmail.com>
---
 pkgs/servers/oauth2-proxy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/oauth2-proxy/default.nix b/pkgs/servers/oauth2-proxy/default.nix
index dfbdf6aabaf3..a5aee60d8bb1 100644
--- a/pkgs/servers/oauth2-proxy/default.nix
+++ b/pkgs/servers/oauth2-proxy/default.nix
@@ -20,6 +20,6 @@ buildGoModule rec {
     description = "A reverse proxy that provides authentication with Google, Github, or other providers";
     homepage = "https://github.com/oauth2-proxy/oauth2-proxy/";
     license = licenses.mit;
-    maintainers = maintainers.teams.serokell.members;
+    maintainers = teams.serokell.members;
   };
 }

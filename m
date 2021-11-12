From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ran: remove default platform
Date: Fri, 12 Nov 2021 17:08:21 +0000
Message-ID: <145653.patch.0e5b5462e71f@nixpkgs.nixlore.dev>
In-Reply-To: <145653@nixpkgs.nixlore.dev>
References: <145653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145653/commits/0e5b5462e71fa973085388bda88ba484a1be9ba0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/ran/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/http/ran/default.nix b/pkgs/servers/http/ran/default.nix
index 5d58506be3ff..087e23b29873 100644
--- a/pkgs/servers/http/ran/default.nix
+++ b/pkgs/servers/http/ran/default.nix
@@ -42,6 +42,5 @@ buildGoModule rec {
     description = "Ran is a simple web server for serving static files";
     license = licenses.mit;
     maintainers = with maintainers; [ tomberek ];
-    platforms = platforms.unix;
   };
 }

From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] varnish: add myself as maintainer
Date: Wed, 10 Aug 2022 17:47:49 +0000
Message-ID: <185950.patch.8410d49d3603@nixpkgs.nixlore.dev>
In-Reply-To: <185950@nixpkgs.nixlore.dev>
References: <185950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185950/commits/8410d49d360307d005bc8cbfcebc1fbcb8c712d7
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and remove fpletz, which removed himself on master in c092a502df79288d791cacd4eb2e844bd032f445

(cherry picked from commit cdbf0d5d673ed2475f29a440f3079588d3123aa6)
---
 pkgs/servers/varnish/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index 556a065d898c..37705cc689de 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -42,7 +42,7 @@ let
         description = "Web application accelerator also known as a caching HTTP reverse proxy";
         homepage = "https://www.varnish-cache.org";
         license = licenses.bsd2;
-        maintainers = with maintainers; [ fpletz ];
+        maintainers = with maintainers; [ ajs124 ];
         platforms = platforms.unix;
       };
     };

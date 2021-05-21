From: "Francesco Zanini" <francesco@zanini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/servers/http/nginx/modules.nix
Date: Fri, 21 May 2021 09:31:53 +0000
Message-ID: <123881.patch.b1dc7e5fba9b@nixpkgs.nixlore.dev>
In-Reply-To: <123881@nixpkgs.nixlore.dev>
References: <123881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123881/commits/b1dc7e5fba9bf76bba25bee2f13b841844e3cc2e
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <rschuetz17@gmail.com>
---
 pkgs/servers/http/nginx/modules.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index f7b24ee898ea..9e086c0a0640 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -491,7 +491,7 @@ in
       rev = "92b80642538eec4cfc98114dec5917b8d820e912";
       sha256 = "0a8d9ifryhhnll7k7jcsf9frshk5yhpsgz7zgxdmw81wbz5hxklc";
     };
-    inputs = [ pkgs.ffmpeg_4 ];
+    inputs = [ pkgs.ffmpeg ];
   };
 
   vod = {

From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] Revert "nodejs-16_x: 16.5.0 -> 16.6.0"
Date: Sat, 04 Sep 2021 19:18:44 +0000
Message-ID: <136717.patch.e9448d6282c7@nixpkgs.nixlore.dev>
In-Reply-To: <136717@nixpkgs.nixlore.dev>
References: <136717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136717/commits/e9448d6282c7994b6996ec132b784cd402c91ee7
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Node.js 16.6.0 fails to build on Darwin

This reverts commit f5de4158dd462c51741ec48be2e47a3f8015930d.

(cherry picked from commit ae780c6e7d454e3d20b5ae34d15981eaf75cf062)
---
 pkgs/development/web/nodejs/v16.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v16.nix b/pkgs/development/web/nodejs/v16.nix
index c89b48ae3dd7..766df734a4aa 100644
--- a/pkgs/development/web/nodejs/v16.nix
+++ b/pkgs/development/web/nodejs/v16.nix
@@ -8,6 +8,6 @@ let
 in
   buildNodejs {
     inherit enableNpm;
-    version = "16.6.0";
-    sha256 = "1ndrqx3k5m62r7nzl5za59m33bx10541n7xbaxxz7088ifh18msw";
+    version = "16.5.0";
+    sha256 = "16dapj5pm2y1m3ldrjjlz8rq9axk85nn316iz02nk6qjs66y6drz";
   }

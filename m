From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] varnish60: 6.0.8 -> 6.0.9
Date: Fri, 26 Nov 2021 18:47:02 +0000
Message-ID: <147518.patch.6885f76a1579@nixpkgs.nixlore.dev>
In-Reply-To: <147518@nixpkgs.nixlore.dev>
References: <147518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147518/commits/6885f76a1579173afcd4a04d0a2644c540d78561
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 31fdf8b75e8fb9b5593644405d650d0ad8341a6f)
---
 pkgs/servers/varnish/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
index 9a4b62fa237f..1ec93eb9e6ec 100644
--- a/pkgs/servers/varnish/default.nix
+++ b/pkgs/servers/varnish/default.nix
@@ -43,8 +43,8 @@ let
 in
 {
   varnish60 = common {
-    version = "6.0.8";
-    sha256 = "1zk83hfxgjq1d0n4zx86q3f05y9f2zc6a1miz1zcvfa052q4bljx";
+    version = "6.0.9";
+    sha256 = "1g0pwyckc0xh6ag6wj082x9wn4q6p6krjgc16fkw1arl71c18wsh";
   };
   varnish62 = common {
     version = "6.2.3";

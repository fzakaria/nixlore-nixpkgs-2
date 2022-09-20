From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] squash! chore(dyff): add additional maintainer
Date: Tue, 20 Sep 2022 07:55:16 +0000
Message-ID: <192036.patch.620c40314c77@nixpkgs.nixlore.dev>
In-Reply-To: <192036@nixpkgs.nixlore.dev>
References: <192036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192036/commits/620c40314c77c76e43d13c530f57744a5bc7548f
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/dyff/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/dyff/default.nix b/pkgs/development/tools/dyff/default.nix
index ab69117eb519..beb3cd3f98a3 100644
--- a/pkgs/development/tools/dyff/default.nix
+++ b/pkgs/development/tools/dyff/default.nix
@@ -52,6 +52,6 @@ buildGoModule rec {
     '';
     homepage = "https://github.com/homeport/dyff";
     license = licenses.mit;
-    maintainers = with maintainers; [ edlimerkaj, jceb ];
+    maintainers = with maintainers; [ edlimerkaj jceb ];
   };
 }

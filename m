From: "heroku-miraheze" <61781343+heroku-miraheze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Update default.nix
Date: Tue, 23 Feb 2021 13:24:46 +0000
Message-ID: <114116.patch.f13cadae364d@nixpkgs.nixlore.dev>
In-Reply-To: <114116@nixpkgs.nixlore.dev>
References: <114116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114116/commits/f13cadae364d82acd600fbb96461b2d309b63c25
X-GitHub-Login: heroku-miraheze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/trafficserver/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/trafficserver/default.nix b/pkgs/servers/trafficserver/default.nix
index a9c41040ad5b..5047fdae185c 100644
--- a/pkgs/servers/trafficserver/default.nix
+++ b/pkgs/servers/trafficserver/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
       plugins to build large scale web applications.
     '';
     license = licenses.asl20;
-    maintainers = with maintainers; [ joaquinito2051 ];
+    maintainers = with maintainers; [ "joaquinito2051" ];
     platforms = platforms.all;
   };
 }

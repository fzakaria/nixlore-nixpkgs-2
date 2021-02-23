From: "heroku-miraheze" <61781343+heroku-miraheze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] Update default.nix
Date: Tue, 23 Feb 2021 13:24:48 +0000
Message-ID: <114116.patch.4b5941de625e@nixpkgs.nixlore.dev>
In-Reply-To: <114116@nixpkgs.nixlore.dev>
References: <114116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114116/commits/4b5941de625ecdc237875e3e167bc18a2a2c7d32
X-GitHub-Login: heroku-miraheze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/trafficserver/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/trafficserver/default.nix b/pkgs/servers/trafficserver/default.nix
index 5047fdae185c..a9c41040ad5b 100644
--- a/pkgs/servers/trafficserver/default.nix
+++ b/pkgs/servers/trafficserver/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
       plugins to build large scale web applications.
     '';
     license = licenses.asl20;
-    maintainers = with maintainers; [ "joaquinito2051" ];
+    maintainers = with maintainers; [ joaquinito2051 ];
     platforms = platforms.all;
   };
 }

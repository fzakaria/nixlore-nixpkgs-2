From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-alertmanager: fix homepage url
Date: Tue, 07 Dec 2021 10:36:28 +0000
Message-ID: <149327.patch.784fae488caa@nixpkgs.nixlore.dev>
In-Reply-To: <149327@nixpkgs.nixlore.dev>
References: <149327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149327/commits/784fae488caab2125659d7c385f433ebb3eb3a4b
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/matrix-alertmanager/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/matrix-alertmanager/default.nix b/pkgs/servers/monitoring/matrix-alertmanager/default.nix
index 54565cfa029e..d41ece8d9bac 100644
--- a/pkgs/servers/monitoring/matrix-alertmanager/default.nix
+++ b/pkgs/servers/monitoring/matrix-alertmanager/default.nix
@@ -31,7 +31,7 @@ mkYarnPackage rec {
 
   meta = with lib; {
     description = "Bot to receive Alertmanager webhook events and forward them to chosen rooms";
-    homepage = "https://git.feneas.org/jaywink/matrix-alertmanager";
+    homepage = "https://github.com/jaywink/matrix-alertmanager";
     license = licenses.mit;
     maintainers = with maintainers; [ yuka ];
     platforms = platforms.all;

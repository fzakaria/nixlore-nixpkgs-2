From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] matrix-alertmanager: fix homepage url
Date: Tue, 07 Dec 2021 09:24:45 +0000
Message-ID: <149309.patch.35c7096dc75f@nixpkgs.nixlore.dev>
In-Reply-To: <149309@nixpkgs.nixlore.dev>
References: <149309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149309/commits/35c7096dc75fdd72e76651b3545291f83626161f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 784fae488caab2125659d7c385f433ebb3eb3a4b)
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

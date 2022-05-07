From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/hadoop.hbase: fix indentation
Date: Sat, 07 May 2022 12:38:23 +0000
Message-ID: <171949.patch.0cd4c3e4c202@nixpkgs.nixlore.dev>
In-Reply-To: <171949@nixpkgs.nixlore.dev>
References: <171949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171949/commits/0cd4c3e4c20214a9ca92aac5dfae7c865c1fec3e
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/hadoop/hbase.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/hadoop/hbase.nix b/nixos/tests/hadoop/hbase.nix
index 8ce4567bff3b..d9d2dac0f658 100644
--- a/nixos/tests/hadoop/hbase.nix
+++ b/nixos/tests/hadoop/hbase.nix
@@ -14,7 +14,7 @@ with pkgs.lib;
       openFirewall = true;
     };
     zookeeperQuorum = "zookeeper";
-    in {
+  in {
     zookeeper = { ... }: {
       services.zookeeper.enable = true;
       networking.firewall.allowedTCPPorts = [ 2181 ];

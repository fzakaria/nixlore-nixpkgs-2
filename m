From: "Sarah Brofeldt" <sarah@qtr.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] apacheKafka: 2.5.0 -> 2.5.1 and adjust scala
Date: Tue, 22 Sep 2020 06:51:17 +0000
Message-ID: <98446.patch.f2edda94c5bd@nixpkgs.nixlore.dev>
In-Reply-To: <98446@nixpkgs.nixlore.dev>
References: <98446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98446/commits/f2edda94c5bd25f8981ce00e85ee3f7ae4a79d1d
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only 2.6.X recommends Scala 2.13, so use 2.12
---
 pkgs/servers/apache-kafka/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
index e3ea6b6297ff..7ae0810f592f 100644
--- a/pkgs/servers/apache-kafka/default.nix
+++ b/pkgs/servers/apache-kafka/default.nix
@@ -12,9 +12,9 @@ let
       jre = jre8;
     };
     "2.5" = {
-      kafkaVersion = "2.5.0";
-      scalaVersion = "2.13";
-      sha256 = "0w3g7ii8x63m2blv2a8c491d0diczpliaqm9f7w5yn98hikh0aqi";
+      kafkaVersion = "2.5.1";
+      scalaVersion = "2.12";
+      sha256 = "1wn4iszrm2rvsfyyr515zx79k5m86davjkcwcwpxcgc4k3q0z7lv";
       jre = jre8;
     };
   };

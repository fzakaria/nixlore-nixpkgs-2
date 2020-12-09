From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cassandra: Add myself as maintainer
Date: Wed, 09 Dec 2020 12:18:05 +0000
Message-ID: <106441.patch.ccdfb9c6ead5@nixpkgs.nixlore.dev>
In-Reply-To: <106441@nixpkgs.nixlore.dev>
References: <106441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106441/commits/ccdfb9c6ead58c3116f1f13ecab27143a9664e09
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/cassandra/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/cassandra/generic.nix b/pkgs/servers/nosql/cassandra/generic.nix
index fc8bdf26e907..487dbdf07e01 100644
--- a/pkgs/servers/nosql/cassandra/generic.nix
+++ b/pkgs/servers/nosql/cassandra/generic.nix
@@ -103,6 +103,6 @@ stdenv.mkDerivation rec {
     description = "A massively scalable open source NoSQL database";
     platforms = platforms.unix;
     license = licenses.asl20;
-    maintainers = [];
+    maintainers = [ maintainers.roberth ];
   };
 }

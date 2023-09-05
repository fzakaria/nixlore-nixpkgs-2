From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apache-jena-fuseki: add darwin support
Date: Tue, 05 Sep 2023 19:49:25 +0000
Message-ID: <253501.patch.0d6cbeb1a0fd@nixpkgs.nixlore.dev>
In-Reply-To: <253501@nixpkgs.nixlore.dev>
References: <253501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253501/commits/0d6cbeb1a0fdd1fe7fc8424f1d1321d77cc5b85c
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/apache-jena/fuseki-binary.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/apache-jena/fuseki-binary.nix b/pkgs/servers/nosql/apache-jena/fuseki-binary.nix
index ac82f7659d9cd..d748cdb7c4ebe 100644
--- a/pkgs/servers/nosql/apache-jena/fuseki-binary.nix
+++ b/pkgs/servers/nosql/apache-jena/fuseki-binary.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     description = "SPARQL server";
     license = licenses.asl20;
     maintainers = with maintainers; [ raskin ];
-    platforms = platforms.linux;
+    platforms = platforms.all;
     homepage = "https://jena.apache.org";
     downloadPage = "https://archive.apache.org/dist/jena/binaries/";
   };

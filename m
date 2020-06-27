From: =?utf-8?q?Manuel_B=C3=A4renz?= <programming@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] pythonPackages.cassandra-driver: Add myself as maintainer
Date: Sat, 27 Jun 2020 10:47:08 +0000
Message-ID: <91662.patch.c28e9928d586@nixpkgs.nixlore.dev>
In-Reply-To: <91662@nixpkgs.nixlore.dev>
References: <91662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91662/commits/c28e9928d586ecbf800ac844989a7ab01fd8087e
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cassandra-driver/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
index 63a96d04c9d3..b3d0a659062c 100644
--- a/pkgs/development/python-modules/cassandra-driver/default.nix
+++ b/pkgs/development/python-modules/cassandra-driver/default.nix
@@ -43,5 +43,6 @@ buildPythonPackage rec {
     description = "A Python client driver for Apache Cassandra";
     homepage = "http://datastax.github.io/python-driver";
     license = licenses.asl20;
+    maintainers = with maintainers; [ turion ];
   };
 }

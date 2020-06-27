From: =?utf-8?q?Manuel_B=C3=A4renz?= <programming@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] WIP don't check
Date: Sat, 27 Jun 2020 10:47:15 +0000
Message-ID: <91662.patch.816cc57f8e20@nixpkgs.nixlore.dev>
In-Reply-To: <91662@nixpkgs.nixlore.dev>
References: <91662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91662/commits/816cc57f8e20d29ed7acf28e26ee4a4938761f36
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cassandra-driver/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cassandra-driver/default.nix b/pkgs/development/python-modules/cassandra-driver/default.nix
index 939bf122c97f..68fe21444367 100644
--- a/pkgs/development/python-modules/cassandra-driver/default.nix
+++ b/pkgs/development/python-modules/cassandra-driver/default.nix
@@ -66,7 +66,7 @@ buildPythonPackage rec {
     "--ignore=tests/unit/io/test_twistedreactor.py"
   ];
   # TODO Maybe the flags were added much earlier back when there were only three tests in io
-  # doCheck = false;
+  doCheck = false;
 
   meta = with lib; {
     description = "A Python client driver for Apache Cassandra";

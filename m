From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/servers/sql/mssql/jdbc/jtds.nix
Date: Tue, 23 Nov 2021 21:39:28 +0000
Message-ID: <147191.patch.b0404e6696d0@nixpkgs.nixlore.dev>
In-Reply-To: <147191@nixpkgs.nixlore.dev>
References: <147191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147191/commits/b0404e6696d017040061864d63a1bccf8b89be60
X-GitHub-Login: cresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mssql/jdbc/jtds.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/mssql/jdbc/jtds.nix b/pkgs/servers/sql/mssql/jdbc/jtds.nix
index 72df5d5d65b0..e67cc1b0ecb9 100644
--- a/pkgs/servers/sql/mssql/jdbc/jtds.nix
+++ b/pkgs/servers/sql/mssql/jdbc/jtds.nix
@@ -22,6 +22,6 @@ stdenv.mkDerivation rec {
     description = "Pure Java (type 4) JDBC 3.0 driver for Microsoft SQL Server";
     homepage = "http://jtds.sourceforge.net/";
     license = licenses.lgpl21;
-    platforms = lib.platforms.unix;
+    platforms = platforms.unix;
   };
 }

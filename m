From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mariadb_107: 10.7.2 -> 10.7.3
Date: Mon, 14 Feb 2022 21:46:50 +0000
Message-ID: <160053.patch.068a321777fc@nixpkgs.nixlore.dev>
In-Reply-To: <160053@nixpkgs.nixlore.dev>
References: <160053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160053/commits/068a321777fca49935072ad2098a774ccc281d7a
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mariadb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 57c6055d6eb1..3c749490ef13 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -252,8 +252,8 @@ in {
   };
   mariadb_107 = mariadbPackage {
     # Supported until 2023-02
-    version = "10.7.2";
-    sha256 = "1cx5s8vq7s3r4w1drmp549kl2nyijzq6ds2mcjyzc7bk9ylipx6p";
+    version = "10.7.3";
+    sha256 = "1m2wa67vvdm61ap8spl18b9vqkmsnq4rfd0248l17jf9zwcnja6s";
   };
   mariadb_108 = mariadbPackage {
     # Supported until 2023-05

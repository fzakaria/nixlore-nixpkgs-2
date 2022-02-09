From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mariadb_108: init at 10.8.1
Date: Wed, 09 Feb 2022 21:58:16 +0000
Message-ID: <158822.patch.21ca2a9da000@nixpkgs.nixlore.dev>
In-Reply-To: <158822@nixpkgs.nixlore.dev>
References: <158822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158822/commits/21ca2a9da0008ce98407ccf2fb7ec608d86c0637
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mariadb/default.nix | 5 +++++
 pkgs/top-level/all-packages.nix      | 1 +
 2 files changed, 6 insertions(+)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 33ac06963248..3254b6f23271 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -255,4 +255,9 @@ in {
     version = "10.7.2";
     sha256 = "1cx5s8vq7s3r4w1drmp549kl2nyijzq6ds2mcjyzc7bk9ylipx6p";
   };
+  mariadb_108 = mariadbPackage {
+    # Supported until 2023-05
+    version = "10.8.1";
+    sha256 = "0ns0z8w3374jrfdrmq7ncag089xwmf7wkr5aq3p9shk1b5mln9z2";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dcaf74238df4..b55306e3e7ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21503,6 +21503,7 @@ with pkgs;
     mariadb_105
     mariadb_106
     mariadb_107
+    mariadb_108
   ;
   mariadb = mariadb_106;
 

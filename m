From: "HariAmoor-professional" <professional@hariamoor.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] add maintainer
Date: Thu, 01 Jun 2023 19:19:48 +0000
Message-ID: <235441.patch.028abff4ce6d@nixpkgs.nixlore.dev>
In-Reply-To: <235441@nixpkgs.nixlore.dev>
References: <235441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235441/commits/028abff4ce6dd2d590b51e35ae58b7c508be0b43
X-GitHub-Login: HariAmoor-professional
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           | 7 +++++++
 pkgs/servers/sql/postgresql/ext/citus.nix | 2 +-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c370d1726acf..0f68544367fe 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6157,6 +6157,13 @@
       fingerprint = "3F35 E4CA CBF4 2DE1 2E90  53E5 03A6 E6F7 8693 6619";
     }];
   };
+  hariamoor = {
+    email = "nixos@hariamoor.me";
+    github = "HariAmoor-professional";
+    name = "Hari Amoor";
+    matrix = "@hariamoor:matrix.org";
+    githubId = 99296920;
+  };
   harrisonthorne = {
     email = "harrisonthorne@proton.me";
     github = "muni-corn";
diff --git a/pkgs/servers/sql/postgresql/ext/citus.nix b/pkgs/servers/sql/postgresql/ext/citus.nix
index bce66ce1e306..9c97d66d1398 100644
--- a/pkgs/servers/sql/postgresql/ext/citus.nix
+++ b/pkgs/servers/sql/postgresql/ext/citus.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Transparent, distributed sharding and replication for PostgreSQL";
     homepage    = "https://www.citusdata.com/";
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ hariamoor ];
     platforms   = platforms.linux;
     license     = licenses.agpl3;
   };

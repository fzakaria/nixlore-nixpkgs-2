From: "andreoss" <andreoss@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] maintainers: add andreoss
Date: Sat, 10 Sep 2022 01:04:48 +0000
Message-ID: <190593.patch.eb5a46481ce6@nixpkgs.nixlore.dev>
In-Reply-To: <190593@nixpkgs.nixlore.dev>
References: <190593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190593/commits/eb5a46481ce6f36d4582cd34562f751e7749c460
X-GitHub-Login: andreoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           | 9 +++++++++
 pkgs/data/fonts/terminus-font/default.nix | 2 +-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2195778492eb..e9952d9ca277 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15478,6 +15478,15 @@
     github = "zuzuleinen";
     githubId = 944919;
   };
+  andreoss = {
+    email = "andreoss@sdf.org";
+    github = "andreoss";
+    githubId = 49783909;
+    name = "andreoss";
+    keys = [{
+      fingerprint = "DC8C DAFD 4571 C1BA A867  09D6 2DB3 9B41 2CDF 97C7";
+    }];
+  };
   quasigod-io = {
     email = "quasigod-io@protonmail.com";
     name = "Michael Belsanti";
diff --git a/pkgs/data/fonts/terminus-font/default.nix b/pkgs/data/fonts/terminus-font/default.nix
index be1a7c66c1ce..8095011ee92e 100644
--- a/pkgs/data/fonts/terminus-font/default.nix
+++ b/pkgs/data/fonts/terminus-font/default.nix
@@ -46,6 +46,6 @@ stdenv.mkDerivation rec {
     '';
     homepage = "http://terminus-font.sourceforge.net/";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ astsmtl ];
+    maintainers = with maintainers; [ astsmtl andreoss ];
   };
 }

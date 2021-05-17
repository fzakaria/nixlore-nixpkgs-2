From: "gfrascadorio" <gfrascadorio@sharklasers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add gfrascadorio
Date: Mon, 17 May 2021 22:02:17 +0000
Message-ID: <123413.patch.30d19f22e2be@nixpkgs.nixlore.dev>
In-Reply-To: <123413@nixpkgs.nixlore.dev>
References: <123413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123413/commits/30d19f22e2be94319010864913f02d89f5c94499
X-GitHub-Login: gfrascadorio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added new entry to maintainers
Fixed new retry package to cite new maintainer
---
 maintainers/maintainer-list.nix     | 6 ++++++
 pkgs/tools/system/retry/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6afb908b7236..10843bf694a4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3657,6 +3657,12 @@
     githubId = 10353047;
     name = "Tobias Happ";
   };
+  gfrascadorio = {
+    email = "gfrascadorio@tutanota.com";
+    github = "gfrascadorio";
+    githubId = 37602871;
+    name = "Galois";
+  };
   ggpeti = {
     email = "ggpeti@gmail.com";
     github = "ggpeti";
diff --git a/pkgs/tools/system/retry/default.nix b/pkgs/tools/system/retry/default.nix
index 3dc4bdb1a191..48125d2df37e 100644
--- a/pkgs/tools/system/retry/default.nix
+++ b/pkgs/tools/system/retry/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     description = "Retry a command until the command succeeds";
     platforms = platforms.all;
     license = licenses.asl20;
-    # maintainers = with maintainers; [ gfrascadorio ];
+    maintainers = with maintainers; [ gfrascadorio ];
   };
 }
 

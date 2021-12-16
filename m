From: "unrooted" <konrad.root.klawikowski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] add requested changes
Date: Thu, 16 Dec 2021 22:34:27 +0000
Message-ID: <151030.patch.5bf0d091e11d@nixpkgs.nixlore.dev>
In-Reply-To: <151030@nixpkgs.nixlore.dev>
References: <151030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151030/commits/5bf0d091e11d510ef49fc948d37081485e250033
X-GitHub-Login: unrooted
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix           | 36 +++++++++++------------
 maintainers/team-list.nix                 |  2 +-
 pkgs/tools/security/gosh/default.nix      |  2 +-
 pkgs/tools/security/sammler/default.nix   |  2 +-
 pkgs/tools/security/snowcrash/default.nix |  2 +-
 5 files changed, 22 insertions(+), 22 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 34eccf246801..e003fc95ed32 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12130,6 +12130,12 @@
     githubId = 122319;
     name = "Renato Alves";
   };
+  unrooted = {
+    name = "Konrad Klawikowski";
+    email = "konrad.root.klawikowski@gmail.com";
+    github = "unrooted";
+    githubId = 30440603;
+  };
   uralbash = {
     email = "root@uralbash.ru";
     github = "uralbash";
@@ -12579,6 +12585,12 @@
     githubId = 78392041;
     name = "Winter";
   };
+  wintrmvte = {
+    name = "Jakub Lutczyn";
+    email = "kubalutczyn@gmail.com";
+    github = "wintrmvte";
+    githubId = 41823252;
+  };
   wirew0rm = {
     email = "alex@wirew0rm.de";
     github = "wirew0rm";
@@ -12657,6 +12669,12 @@
     githubId = 28888242;
     name = "WORLDofPEACE";
   };
+  wr0belj = {
+    name = "Jakub Wróbel";
+    email = "wrobel.jakub@protonmail.com";
+    github = "wr0belj";
+    githubId = 40501814;
+  };
   wscott = {
     email = "wsc9tt@gmail.com";
     github = "wscott";
@@ -13414,22 +13432,4 @@
     github = "jpagex";
     githubId = 635768;
   };
-  unrooted = {
-    name = "Konrad Klawikowski";
-    email = "konrad.root.klawikowski@gmail.com";
-    github = "unrooted";
-    githubId = 30440603;
-  };
-  wr0belj = {
-    name = "Jakub Wróbel";
-    email = "wrobel.jakub@protonmail.com";
-    github = "wr0belj";
-    githubId = 40501814;
-  };
-  wintrmvte = {
-    name = "Jakub Lutczyn";
-    email = "kubalutczyn@gmail.com";
-    github = "wintrmvte";
-    githubId = 41823252;
-  };
 }
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 8a884585cae9..353c694459ff 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -253,7 +253,7 @@ with lib.maintainers; {
       wr0belj
       wintrmvte
     ];
-    scope = "Maintain Red Code Labs related packages and modules"
+    scope = "Maintain Red Code Labs related packages and modules."
   };
 
   sage = {
diff --git a/pkgs/tools/security/gosh/default.nix b/pkgs/tools/security/gosh/default.nix
index 67c17dc742f5..20cdd25e7284 100644
--- a/pkgs/tools/security/gosh/default.nix
+++ b/pkgs/tools/security/gosh/default.nix
@@ -26,6 +26,6 @@ buildGoModule rec {
     description = "Reverse/bind shell generator";
     homepage = "https://github.com/redcode-labs/GoSH";
     license = licenses.mit;
-    maintainers = with maintainers; [ fab unrooted wr0belj wintrmvte ];
+    maintainers = with maintainers; [ fab ] ++ teams.redcodelabs.members;
   };
 }
diff --git a/pkgs/tools/security/sammler/default.nix b/pkgs/tools/security/sammler/default.nix
index 3d992ad9d5f5..f9567147e4e6 100644
--- a/pkgs/tools/security/sammler/default.nix
+++ b/pkgs/tools/security/sammler/default.nix
@@ -25,6 +25,6 @@ buildGoModule rec {
     description = "Tool to extract useful data from documents";
     homepage = "https://github.com/redcode-labs/Sammler";
     license = licenses.mit;
-    maintainers = with maintainers; [ fab unrooted wr0belj wintrmvte ];
+    maintainers = with maintainers; [ fab ] ++ teams.redcodelabs.members;
   };
 }
diff --git a/pkgs/tools/security/snowcrash/default.nix b/pkgs/tools/security/snowcrash/default.nix
index 651a200443be..18325e4094a3 100644
--- a/pkgs/tools/security/snowcrash/default.nix
+++ b/pkgs/tools/security/snowcrash/default.nix
@@ -28,6 +28,6 @@ buildGoModule rec {
     description = "Polyglot payload generator";
     homepage = "https://github.com/redcode-labs/SNOWCRASH";
     license = with licenses; [ mit ];
-    maintainers = with maintainers; [ fab unrooted wr0belj wintrmvte ];
+    maintainers = with maintainers; [ fab ] ++ teams.redcodelabs.members;
   };
 }

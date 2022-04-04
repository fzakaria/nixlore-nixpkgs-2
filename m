From: "Tomas Morstein" <nix@fooboo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] maintainers: fix sorting and structure post-rebase
Date: Mon, 04 Apr 2022 18:52:00 +0000
Message-ID: <167220.patch.34f95e91e5ba@nixpkgs.nixlore.dev>
In-Reply-To: <167220@nixpkgs.nixlore.dev>
References: <167220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167220/commits/34f95e91e5ba12dbdfd487110e8b1500aab1915e
X-GitHub-Login: ztmr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 88c27fd6c19a..b89e94224260 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25765,6 +25765,15 @@
     githubId = 332534;
     name = "Zach Shipko";
   };
+  ztmr = {
+    name = "Tomas Morstein";
+    github = "ztmr";
+    githubId = 1504424;
+    matrix = "@ztmr:matrix.org";
+    keys = [{
+      fingerprint = "A8C4 D329 0201 B564 7F55  7BC8 1352 80C2 690F CF0F";
+    }];
+  };
   ztzg = {
     email = "dd@crosstwine.com";
     github = "ztzg";
@@ -25807,15 +25816,5 @@
     githubId = 59917878;
     name = "Mathias Zhang";
   };
-  ztmr = {
-    name = "Tomas Morstein";
-    email = "ztmr@users.noreply.github.com";
-    github = "ztmr";
-    githubId = 1504424;
-    keys = [{
-      longkeyid = "rsa4096/0x135280C2690FCF0F";
-      fingerprint = "A8C4 D329 0201 B564 7F55  7BC8 1352 80C2 690F CF0F";
-    }];
-  };
 }
 # Keep the list alphabetically sorted.

From: "Narek Asadorian" <nasadorian@salesforce.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add nasadorian
Date: Tue, 25 Aug 2020 01:46:45 +0000
Message-ID: <96222.patch.b8996cb7eb70@nixpkgs.nixlore.dev>
In-Reply-To: <96222@nixpkgs.nixlore.dev>
References: <96222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96222/commits/b8996cb7eb70ca9ecc55a8aa72833b4e271a2b8a
X-GitHub-Login: nasadorian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maintainers: add nasadorian
---
 maintainers/maintainer-list.nix            | 6 ++++++
 pkgs/tools/networking/slackcat/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a35b7956d3ca..fb53c93c4f80 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5935,6 +5935,12 @@
     githubId = 1916245;
     name = "Fernando Jose Pando";
   };
+  nasadorian = {
+    email = "narek.asadorian@gmail.com";
+    github = "nasadorian";
+    githubId = 1136563;
+    name = "Narek Asadorian";
+  };
   Nate-Devv = {
     email = "natedevv@gmail.com";
     name = "Nathan Moore";
diff --git a/pkgs/tools/networking/slackcat/default.nix b/pkgs/tools/networking/slackcat/default.nix
index 976d8011c71f..69d911a1366b 100644
--- a/pkgs/tools/networking/slackcat/default.nix
+++ b/pkgs/tools/networking/slackcat/default.nix
@@ -15,6 +15,6 @@ buildGoPackage rec {
     description = "CLI utility to post files and command output to slack";
     homepage = "http://slackcat.chat/";
     license = licenses.mit;
-    maintainers = with maintainers; [];
+    maintainers = with maintainers; [ nasadorian ];
   };
 }

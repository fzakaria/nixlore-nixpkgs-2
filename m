From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Add new maintainer: hraban
Date: Wed, 04 Jan 2023 11:10:20 +0000
Message-ID: <209024.patch.a4c773993a41@nixpkgs.nixlore.dev>
In-Reply-To: <209024@nixpkgs.nixlore.dev>
References: <209024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209024/commits/a4c773993a41a0c31d04a2c2d4aba71a64178711
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 maintainers/team-list.nix       | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b4cd3901e135..8339bbd0739d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6230,6 +6230,12 @@
     githubId = 53281855;
     name = "hqurve";
   };
+  hraban = {
+    email = "hraban@0brg.net";
+    github = "hraban";
+    githubId = 137852;
+    name = "Hraban Luyat";
+  };
   hrdinka = {
     email = "c.nix@hrdinka.at";
     github = "hrdinka";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 34f4576054ee..88dbdd4dfccb 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -431,6 +431,7 @@ with lib.maintainers; {
       lukego
       nagy
       uthar
+      hraban
     ];
     githubTeams = [
       "lisp"

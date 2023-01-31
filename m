From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] maintainers: add mercury team
Date: Tue, 31 Jan 2023 17:42:24 +0000
Message-ID: <213817.patch.eef45204bab5@nixpkgs.nixlore.dev>
In-Reply-To: <213817@nixpkgs.nixlore.dev>
References: <213817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213817/commits/eef45204bab59d1e3d9a6370e35271afddd385d1
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 208e3539f77c..7124a44f5f95 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -534,6 +534,15 @@ with lib.maintainers; {
     shortName = "Matrix";
   };
 
+  mercury = {
+    members = [
+      _9999years
+      Gabriella439
+    ];
+    scope = "mercury.com engineers working on Haskell.";
+    shortName = "Mercury";
+  };
+
   mobile = {
     members = [
       samueldr

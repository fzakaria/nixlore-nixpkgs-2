From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] maintainers: add mercury team
Date: Mon, 24 Apr 2023 17:35:18 +0000
Message-ID: <227985.patch.c072d7867d21@nixpkgs.nixlore.dev>
In-Reply-To: <227985@nixpkgs.nixlore.dev>
References: <227985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227985/commits/c072d7867d215c0d5db843ef90fb2393a67384f5
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 3423ec3e183c..32f506ffc2ca 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -556,6 +556,15 @@ with lib.maintainers; {
     shortName = "Minimal Bootstrap";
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

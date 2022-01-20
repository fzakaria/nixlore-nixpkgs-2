From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] maintainers.sphinx: add
Date: Thu, 20 Jan 2022 23:50:32 +0000
Message-ID: <155976.patch.eb89e048138a@nixpkgs.nixlore.dev>
In-Reply-To: <155976@nixpkgs.nixlore.dev>
References: <155976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155976/commits/eb89e048138ad9ceeb6bfea48ca542556166aa2c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 361be88045f1..5b70a7b1e633 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -278,6 +278,13 @@ with lib.maintainers; {
     scope = "Maintain SageMath and the dependencies that are likely to break it.";
   };
 
+  sphinx = {
+    members = [
+      SuperSandro2000
+    ];
+    scope = "Maintain Sphinx related packages.";
+  };
+
   serokell = {
     # Verify additions by approval of an already existing member of the team.
     members = [

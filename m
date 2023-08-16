From: "Leandro Reina" <leandro.reina@ororatech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add kip93
Date: Wed, 16 Aug 2023 11:40:56 +0000
Message-ID: <249520.patch.fe579efd1ac2@nixpkgs.nixlore.dev>
In-Reply-To: <249520@nixpkgs.nixlore.dev>
References: <249520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249520/commits/fe579efd1ac20ba59bbc7a46a89697949710870e
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 maintainers/team-list.nix       | 4 +++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index dbb6b7f71535..a9163fd54428 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8976,6 +8976,13 @@
     githubId = 691290;
     name = "Keshav Kini";
   };
+  kip93 = {
+    name = "Leandro Reina Kiperman";
+    email = "leandro@kip93.net";
+    matrix = "@kip93:matrix.org";
+    github = "kip93";
+    githubId = 26793632;
+  };
   kira-bruneau = {
     email = "kira.bruneau@pm.me";
     name = "Kira Bruneau";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 929edd401e55..a3ba8349b82c 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -673,7 +673,9 @@ with lib.maintainers; {
     shortName = "OroraTech GmbH. employees";
     scope = "Team for packages maintained by employees of OroraTech GmbH.";
     # Edits to this list should only be done by an already existing member.
-    members = [ ];
+    members = [
+      kip93
+    ];
   };
 
   pantheon = {

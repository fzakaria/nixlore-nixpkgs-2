From: "Leandro Reina" <leandro.reina@ororatech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers: add victormeriqui
Date: Wed, 16 Aug 2023 11:40:57 +0000
Message-ID: <249520.patch.70d93c134131@nixpkgs.nixlore.dev>
In-Reply-To: <249520@nixpkgs.nixlore.dev>
References: <249520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249520/commits/70d93c13413177e950125ac44eecdd14a85aacea
X-GitHub-Login: kip93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 maintainers/team-list.nix       | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a9163fd54428..434c50f414a7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17770,6 +17770,12 @@
     githubId = 245573;
     name = "Dmitry Kalinkin";
   };
+  victormeriqui = {
+    name = "Victor Meriqui";
+    email = "victor.meriqui@ororatech.com";
+    github = "victormeriqui";
+    githubId = 1396008;
+  };
   victormignot = {
     email = "root@victormignot.fr";
     github = "victormignot";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index a3ba8349b82c..4142b579f715 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -675,6 +675,7 @@ with lib.maintainers; {
     # Edits to this list should only be done by an already existing member.
     members = [
       kip93
+      victormeriqui
     ];
   };
 

From: "adarshb20" <adarshb@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update maintainers and release note section
Date: Tue, 15 Nov 2022 12:36:54 +0000
Message-ID: <201310.patch.01becd5ccb64@nixpkgs.nixlore.dev>
In-Reply-To: <201310@nixpkgs.nixlore.dev>
References: <201310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201310/commits/01becd5ccb641d11bd4652e9224677a15c9b4de1
X-GitHub-Login: adarshb20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                   | 6 ++++++
 nixos/doc/manual/release-notes/rl-2211.section.md | 2 ++
 pkgs/servers/nosql/arangodb/default.nix           | 2 +-
 3 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5eefec1f48f1..2dcdd3e06b6a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -293,6 +293,12 @@
     githubId = 749381;
     name = "Adam Tulinius";
   };
+  adarsh = {
+    email = "adarshb94@gmail.com";
+    github = "adarshb20";
+    githubId = 18482538;
+    name = "Adarsh B";
+  };
   adelbertc = {
     email = "adelbertc@gmail.com";
     github = "adelbertc";
diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
index 9b5257ca8e1e..67e10ce95b80 100644
--- a/nixos/doc/manual/release-notes/rl-2211.section.md
+++ b/nixos/doc/manual/release-notes/rl-2211.section.md
@@ -369,4 +369,6 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
 
 - The `nodePackages` package set now defaults to the LTS release in the `nodejs` package again, instead of being pinned to `nodejs-14_x`. Several updates to node2nix have been made for compatibility with newer Node.js and npm versions and a new `postRebuild` hook has been added for packages to perform extra build steps before the npm install step prunes dev dependencies.
 
+- The `arangodb` package version is bumped from 3.5.3 to 3.9.3.
+
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
index d678c6cb192a..c7d8eab479f4 100644
--- a/pkgs/servers/nosql/arangodb/default.nix
+++ b/pkgs/servers/nosql/arangodb/default.nix
@@ -44,7 +44,7 @@ let
       description = "A native multi-model database with flexible data models for documents, graphs, and key-values";
       license = licenses.asl20;
       platforms = platforms.linux;
-      maintainers = [ maintainers.flosse ];
+      maintainers = [ maintainers.flosse maintainers.adarsh ];
     };
   };
 in {

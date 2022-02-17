From: "Joshua Potter" <jrpotter2112@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add self as maintainer.
Date: Thu, 17 Feb 2022 11:29:45 +0000
Message-ID: <160452.patch.531ff216711a@nixpkgs.nixlore.dev>
In-Reply-To: <160452@nixpkgs.nixlore.dev>
References: <160452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160452/commits/531ff216711a62f48db7413f69282c01eec30313
X-GitHub-Login: jrpotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                   | 6 ++++++
 pkgs/applications/misc/gremlin-server/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1e9a4fbed442..2bbaf33bc68a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6024,6 +6024,12 @@
     githubId = 4611077;
     name = "Raymond Gauthier";
   };
+  jrpotter = {
+    email = "jrpotter2112@gmail.com";
+    github = "jrpotter";
+    githubId = 3267697;
+    name = "Joshua Potter";
+  };
   jschievink = {
     email = "jonasschievink@gmail.com";
     matrix = "@jschievink:matrix.org";
diff --git a/pkgs/applications/misc/gremlin-server/default.nix b/pkgs/applications/misc/gremlin-server/default.nix
index 267789e6ff6d..70068ec21f88 100644
--- a/pkgs/applications/misc/gremlin-server/default.nix
+++ b/pkgs/applications/misc/gremlin-server/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     homepage = "https://tinkerpop.apache.org/";
     description = "Server of the Apache TinkerPop graph computing framework";
     license = licenses.asl20;
-    maintainers = [ maintainers.lewo ];
+    maintainers = [ maintainers.jrpotter ];
     platforms = platforms.all;
   };
 }

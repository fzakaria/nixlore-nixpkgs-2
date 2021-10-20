From: "Armin Rothfuss" <armin@rothfuss-web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] eclipses.plugins: Add r3dl3g as maintainer for ivy eclipse plugins. Short decription and add longDescription instead.
Date: Wed, 20 Oct 2021 19:44:55 +0000
Message-ID: <142407.patch.30a759c7ef40@nixpkgs.nixlore.dev>
In-Reply-To: <142407@nixpkgs.nixlore.dev>
References: <142407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142407/commits/30a759c7ef40daa9f465d1384fe4960614b87c9c
X-GitHub-Login: r3dl3g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/eclipse/plugins.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
index 619f7ecd3750..337479b16bc6 100644
--- a/pkgs/applications/editors/eclipse/plugins.nix
+++ b/pkgs/applications/editors/eclipse/plugins.nix
@@ -658,6 +658,7 @@ rec {
       description = "A plugin which integrates Apache Ivy's dependency management";
       license = licenses.asl20;
       platforms = platforms.all;
+      maintainers = [ maintainers.r3dl3g ];
     };
   };
 
@@ -677,9 +678,14 @@ rec {
 
     meta = with lib; {
       homepage = "https://ant.apache.org/ivy/ivyde/index.html";
-      description = "A graph viewer of the resolved dependencies. It is an optional dependency of Apache IvyDE since it requires additional plugins to be installed (Zest).";
+      description = "A graph viewer of the resolved dependencies.";
+      longDescription = ''
+        Apache IvyDE Resolve Visualizer is an optional dependency of Apache IvyDE since
+        it requires additional plugins to be installed (Zest).
+      '';
       license = licenses.asl20;
       platforms = platforms.all;
+      maintainers = [ maintainers.r3dl3g ];
     };
   };
 
@@ -702,6 +708,7 @@ rec {
       description = "A popular dependency manager focusing on flexibility and simplicity";
       license = licenses.asl20;
       platforms = platforms.all;
+      maintainers = [ maintainers.r3dl3g ];
     };
   };
 
@@ -724,6 +731,7 @@ rec {
       description = "Ant Tasks integrated into Eclipse's Ant runtime";
       license = licenses.asl20;
       platforms = platforms.all;
+      maintainers = [ maintainers.r3dl3g ];
     };
   };
 }

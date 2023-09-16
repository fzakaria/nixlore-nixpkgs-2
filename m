From: "stepech" <stepech@stepech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: Remove stepech
Date: Sat, 16 Sep 2023 21:46:20 +0000
Message-ID: <255545.patch.ef702cfb68ad@nixpkgs.nixlore.dev>
In-Reply-To: <255545@nixpkgs.nixlore.dev>
References: <255545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255545/commits/ef702cfb68add75931e5a473c02af5ae021ebf1e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3a39b2c727880a67b02e66f26ddaa21f3be9983e)
---
 maintainers/maintainer-list.nix             | 6 ------
 pkgs/tools/networking/burpsuite/default.nix | 2 +-
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d44c47caf429..7d052d47676f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15104,12 +15104,6 @@
       fingerprint = "5D8B FA8B 286A C2EF 6EE4  8598 F742 B72C 8926 1A51";
     }];
   };
-  stepech = {
-    name = "stepech";
-    github = "stepech";
-    githubId = 29132060;
-    matrix = "@stepech:matrix.org";
-  };
   stephank = {
     email = "nix@stephank.nl";
     matrix = "@skochen:matrix.org";
diff --git a/pkgs/tools/networking/burpsuite/default.nix b/pkgs/tools/networking/burpsuite/default.nix
index 840890a12ed9..20470082000b 100644
--- a/pkgs/tools/networking/burpsuite/default.nix
+++ b/pkgs/tools/networking/burpsuite/default.nix
@@ -74,6 +74,6 @@ buildFHSEnv {
     license = licenses.unfree;
     platforms = jdk.meta.platforms;
     hydraPlatforms = [ ];
-    maintainers = with maintainers; [ bennofs stepech ];
+    maintainers = with maintainers; [ bennofs ];
   };
 }

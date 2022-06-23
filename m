From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/53] maintainers: remove nslqqq
Date: Thu, 23 Jun 2022 00:43:58 +0000
Message-ID: <178656.patch.cfd9d6405bfd@nixpkgs.nixlore.dev>
In-Reply-To: <178656@nixpkgs.nixlore.dev>
References: <178656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178656/commits/cfd9d6405bfdebcfdc34af41c92176efa3d228eb
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no github account
---
 maintainers/maintainer-list.nix                    | 4 ----
 pkgs/development/python-modules/linode/default.nix | 3 +--
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 90e528a42014..c8495e449be0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9371,10 +9371,6 @@
     githubId = 20391;
     name = "Nahum Shalman";
   };
-  nslqqq = {
-    email = "nslqqq@gmail.com";
-    name = "Nikita Mikhailov";
-  };
   nthorne = {
     email = "notrupertthorne@gmail.com";
     github = "nthorne";
diff --git a/pkgs/development/python-modules/linode/default.nix b/pkgs/development/python-modules/linode/default.nix
index 3433c0e5717c..c7a60201ee88 100644
--- a/pkgs/development/python-modules/linode/default.nix
+++ b/pkgs/development/python-modules/linode/default.nix
@@ -19,7 +19,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/ghickman/linode";
     description = "A thin python wrapper around Linode's API";
     license = licenses.mit;
-    maintainers = with maintainers; [ nslqqq ];
+    maintainers = with maintainers; [ ];
   };
-
 }

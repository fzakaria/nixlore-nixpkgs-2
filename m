From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/25] sourcehut.gitsrht: check buildGoModule
Date: Tue, 23 Jun 2020 01:15:38 +0000
Message-ID: <91324.patch.9cd8979d6963@nixpkgs.nixlore.dev>
In-Reply-To: <91324@nixpkgs.nixlore.dev>
References: <91324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91324/commits/9cd8979d6963e312cde9a12cf2775a3253f8d8e4
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/sourcehut/git.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/applications/version-management/sourcehut/git.nix b/pkgs/applications/version-management/sourcehut/git.nix
index 985edf33be9a..fad664db238f 100644
--- a/pkgs/applications/version-management/sourcehut/git.nix
+++ b/pkgs/applications/version-management/sourcehut/git.nix
@@ -11,8 +11,6 @@ let
     pname = "gitsrht-shell";
 
     vendorSha256 = "1zvbqn4r940mibn4h1cqz94gbr476scm281ps361n0rfqlimw8g5";
-
-    doCheck = false;
   };
 
   buildDispatcher = src: buildGoModule {
@@ -20,8 +18,6 @@ let
     pname = "gitsrht-dispatcher";
 
     vendorSha256 = "1lzkf13m54pq0gnn3bcxc80nfg76hgck4l8q8jpaicrsiwgcyrd9";
-
-    doCheck = false;
   };
 
   buildKeys = src: buildGoModule {
@@ -29,8 +25,6 @@ let
     pname = "gitsrht-keys";
 
     vendorSha256 = "08g3cvxq2zkdqbbb9r9rvdg23fs7hn5zqf7fzhr792f6mshdm5v2";
-
-    doCheck = false;
   };
 
   buildUpdateHook = src: buildGoModule {
@@ -38,8 +32,6 @@ let
     pname = "gitsrht-update-hook";
 
     vendorSha256 = "1rmv3p60g6w4h4v9wx99jkyx0q02snslyjrjy9n1flardjs01b63";
-
-    doCheck = false;
   };
 
   buildAPI = src: buildGoModule {
@@ -47,8 +39,6 @@ let
     pname = "gitsrht-api";
 
     vendorSha256 = "1drrs3wrvhw8lp0877zkbx8gnbxly3fsqynww9vplajkx62z5m3a";
-
-    doCheck = false;
   };
 in buildPythonPackage rec {
   pname = "gitsrht";

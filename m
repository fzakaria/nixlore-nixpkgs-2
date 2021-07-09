From: =?utf-8?q?Justin_Bed=C5=91?= <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] drop R_cache from packagesRequiringHome
Date: Fri, 09 Jul 2021 11:05:54 +0000
Message-ID: <129746.patch.6eeb710d5c8f@nixpkgs.nixlore.dev>
In-Reply-To: <129746@nixpkgs.nixlore.dev>
References: <129746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129746/commits/6eeb710d5c8f740b6811ba799a73e6bbdbc4244e
X-GitHub-Login: tomcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 73e0d8babad0..9d737777d985 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -674,7 +674,6 @@ let
   ];
 
   packagesRequiringHome = [
-    "R_cache"  # tries to write to home folder on check
   ];
 
   packagesToSkipCheck = [

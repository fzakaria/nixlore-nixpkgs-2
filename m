From: "Giulio De Pasquale" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/build-support/fetchgithub/default.nix
Date: Mon, 22 Nov 2021 11:42:23 +0000
Message-ID: <146991.patch.c1216bbf5859@nixpkgs.nixlore.dev>
In-Reply-To: <146991@nixpkgs.nixlore.dev>
References: <146991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146991/commits/c1216bbf5859fb1354a84a7aedca27063a664911
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/build-support/fetchgithub/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 0f6a8b471b8c..c8eea21a9eb0 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -31,7 +31,7 @@ let
   fetcherArgs = (if useFetchGit
     then {
       inherit deepClone fetchSubmodules; url = "${baseUrl}.git";
-    } // lib.optionalAttrs (leaveDotGit != null) { inherit leaveDotGit; } 
+    } // lib.optionalAttrs (leaveDotGit != null) { inherit leaveDotGit; }
       # rev is not compulsory for fetchGit.
       // lib.optionalAttrs (rev != null) { inherit rev; }
     else { url = "${baseUrl}/archive/${rev}.tar.gz"; }

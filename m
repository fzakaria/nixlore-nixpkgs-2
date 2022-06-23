From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/53] maintainers: remove msackman
Date: Thu, 23 Jun 2022 00:44:01 +0000
Message-ID: <178656.patch.246a4998764c@nixpkgs.nixlore.dev>
In-Reply-To: <178656@nixpkgs.nixlore.dev>
References: <178656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178656/commits/246a4998764cb0f50d7918431658bea9ed36c67f
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no github account
---
 maintainers/maintainer-list.nix           | 4 ----
 pkgs/tools/networking/ndjbdns/default.nix | 2 +-
 2 files changed, 1 insertion(+), 5 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 661ccd8f8449..8eae2ef876d5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8733,10 +8733,6 @@
     githubId = 839693;
     name = "Ingolf Wanger";
   };
-  msackman = {
-    email = "matthew@wellquite.org";
-    name = "Matthew Sackman";
-  };
   mschneider = {
     email = "markus.schneider.sic+nix@gmail.com";
     name = "Markus Schneider";
diff --git a/pkgs/tools/networking/ndjbdns/default.nix b/pkgs/tools/networking/ndjbdns/default.nix
index 651cbab86d93..ad3bf6752786 100644
--- a/pkgs/tools/networking/ndjbdns/default.nix
+++ b/pkgs/tools/networking/ndjbdns/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
     '';
     homepage = "http://pjp.dgplug.org/ndjbdns/";
     license = licenses.gpl2;
-    maintainers = [ maintainers.msackman ];
+    maintainers = [ ];
     platforms = platforms.linux ++ platforms.darwin;
   };
 

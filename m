From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vdrPlugins.epgsearch: 20191202 -> 2.4.1
Date: Thu, 28 Oct 2021 20:46:33 +0000
Message-ID: <143470.patch.cbca6fc0df00@nixpkgs.nixlore.dev>
In-Reply-To: <143470@nixpkgs.nixlore.dev>
References: <143470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143470/commits/cbca6fc0df005fe20e2256e8c42c0c40c6785e0c
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/vdr/plugins.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/vdr/plugins.nix b/pkgs/applications/video/vdr/plugins.nix
index 6f701779d4d1..d694ad8004e0 100644
--- a/pkgs/applications/video/vdr/plugins.nix
+++ b/pkgs/applications/video/vdr/plugins.nix
@@ -130,12 +130,12 @@ in {
 
   epgsearch = stdenv.mkDerivation rec {
     pname = "vdr-epgsearch";
-    version = "20191202";
+    version = "2.4.1";
 
     src = fetchgit {
       url = "git://projects.vdr-developer.org/vdr-plugin-epgsearch.git";
-      sha256 = "18kskwnnscr4rb4yzfikw1la318zjgraf340cl7n9z77chi2gi8m";
-      rev = "602d66c55964998ce25c6c57b302949a9517f149";
+      sha256 = "sha256-UlbPCkUFN0Gyxjw9xq2STFTDZRVcPPNjadSQd4o2o9U=";
+      rev = "v${version}";
     };
 
     postPatch = ''

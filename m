From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] eclipses.plugins.drools: 7.17.0.Final -> 7.47.0.Final
Date: Sun, 02 Jan 2022 19:15:50 +0000
Message-ID: <153244.patch.16400ebbc9e2@nixpkgs.nixlore.dev>
In-Reply-To: <153244@nixpkgs.nixlore.dev>
References: <153244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153244/commits/16400ebbc9e2493b543ae2e050847fb5bc96ebc8
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

older version was incompatible with new eclipse 2020-12
---
 pkgs/applications/editors/eclipse/plugins.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
index 18f25202d8b2..71255aca6b5f 100644
--- a/pkgs/applications/editors/eclipse/plugins.nix
+++ b/pkgs/applications/editors/eclipse/plugins.nix
@@ -377,13 +377,13 @@ rec {
 
   drools = buildEclipseUpdateSite rec {
     name = "drools-${version}";
-    version = "7.17.0.Final";
+    version = "7.47.0.Final";
 
     srcUrl = "https://download.jboss.org/drools/release/${version}/droolsjbpm-tools-distribution-${version}.zip";
 
     src = fetchzip {
       url = srcUrl;
-      hash = "sha512-dWTS72R2VRgGnG6JafMwZ+wd+1e13pil0SAz2HDMXUmtgYa9iLLtma3SjcDJeWdOoblzWHRu7Ihblx3+Ogb2sQ==";
+      sha512 = "1s9vnbap7mxfmjya0p7xsa2rjcpm5n15yfiqwv540jdyjf08fmy1pxj7q7g5z1z55a4yzcy7akgdc959j24k727709acafs6y0zy308";
       postFetch = ''
         # update site is a couple levels deep, alongside some other irrelevant stuff
         cd $out;
@@ -400,7 +400,7 @@ rec {
     #in configuration.nix
     runtime = fetchzip {
       url = srcUrl;
-      sha512 = "17id5biqgfjxv7qfjx4i6x1dkp4b2lsr42sgxyy8dp71ankajjiwhz499wmyl869873n1kgz790la04jya8b0nkdqsq4vyr3i591l07";
+      sha512 = "34fq2yxlcrmgxdcclz4nmk8kkwkr7az61bh00avayxaiqny1fzcya1cbw0vn5wrbkxrz2j50ykp1ihfmwqgyg13057ia8fcrj19n6wi";
       postFetch = ''
         chmod go-w $out;
 

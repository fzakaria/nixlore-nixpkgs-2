From: "Xel" <mcfrankline@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix whitespace and maintainers
Date: Mon, 20 Mar 2023 13:38:18 +0000
Message-ID: <222194.patch.5a324c2bad5b@nixpkgs.nixlore.dev>
In-Reply-To: <222194@nixpkgs.nixlore.dev>
References: <222194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222194/commits/5a324c2bad5bd6cb22788f0f825a9a483eca8723
X-GitHub-Login: xel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          | 6 ++++++
 pkgs/tools/misc/countryfetch/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix          | 4 ++--
 3 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cdf361cb60d8..9b923bb29ac6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16422,6 +16422,12 @@
     githubId = 36407913;
     name = "Uli Baum";
   };
+  xel = {
+    email = "xel@github.com";
+    github = "xel";
+    githubId = 886449;
+    name = "Elorm";
+  };
   xfix = {
     email = "konrad@borowski.pw";
     matrix = "@xfix:matrix.org";
diff --git a/pkgs/tools/misc/countryfetch/default.nix b/pkgs/tools/misc/countryfetch/default.nix
index 5895b5a19b27..c6fed5335af3 100644
--- a/pkgs/tools/misc/countryfetch/default.nix
+++ b/pkgs/tools/misc/countryfetch/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "countryfetch";
-  version = "unstable-2023-03-11"; 
+  version = "unstable-2023-03-11";
 
   src = fetchFromGitHub {
     owner = "CondensedMilk7";
     repo = pname;
     rev = "6ad9f39743f73e61a749e535a00dade5158744b7";
-    sha256 = "1qiv1r6rs0xax964khsb7v7hz0r2siy94gyy420qgak3rpjs8mwg"; 
+    sha256 = "1qiv1r6rs0xax964khsb7v7hz0r2siy94gyy420qgak3rpjs8mwg";
   };
 
   vendorSha256 = "hHojtd0UZAov1mhNCudWm2GVEVlKqGculxaszwfea5Q=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f92b76ab495a..18292c2e981f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -465,9 +465,9 @@ with pkgs;
   confy = callPackage ../applications/misc/confy { };
 
   coordgenlibs  = callPackage ../development/libraries/coordgenlibs { };
-   
+
   copilot-cli = callPackage ../tools/admin/copilot-cli { };
-  
+
   countryfetch = callPackage ../tools/misc/countryfetch { };
 
   cp437 = callPackage ../tools/misc/cp437 { };

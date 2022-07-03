From: "Charlotte Van Petegem" <charlotte@vanpetegem.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jdt-language-server: 1.8.0 -> 1.13.0
Date: Sun, 03 Jul 2022 13:46:40 +0000
Message-ID: <180010.patch.432bd70f7db8@nixpkgs.nixlore.dev>
In-Reply-To: <180010@nixpkgs.nixlore.dev>
References: <180010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180010/commits/432bd70f7db8558b44cf52d713eb1de8bba6fac8
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/jdt-language-server/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/jdt-language-server/default.nix b/pkgs/development/tools/jdt-language-server/default.nix
index 7111aebf74ea..00a9945c9fb7 100644
--- a/pkgs/development/tools/jdt-language-server/default.nix
+++ b/pkgs/development/tools/jdt-language-server/default.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation rec {
   pname = "jdt-language-server";
-  version = "1.8.0";
-  timestamp = "202201261434";
+  version = "1.13.0";
+  timestamp = "202206301721";
 
   src = fetchurl {
     url = "https://download.eclipse.org/jdtls/milestones/${version}/jdt-language-server-${version}-${timestamp}.tar.gz";
-    sha256 = "0wlnsr72hncdqrbpgfl9hgwqw9d9rppq4iymnjmgfn51rjcqadv8";
+    sha256 = "WimtKNdl9AgQaoexR7I5aWlCoR8i+VDFLcNxdvzpz8k=";
   };
 
   sourceRoot = ".";
@@ -101,4 +101,3 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ matt-snider ];
   };
 }
-

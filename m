From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] arangodb: 3.4.8 -> 3.9.3
Date: Fri, 11 Aug 2023 18:31:53 +0000
Message-ID: <248568.patch.5e4300fd405c@nixpkgs.nixlore.dev>
In-Reply-To: <248568@nixpkgs.nixlore.dev>
References: <248568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248568/commits/5e4300fd405c406add0ccda857ada624d0ec7da8
X-GitHub-Login: arunabh98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6adc814216e6..cefa850e03ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1414,10 +1414,9 @@ with pkgs;
 
   arandr = callPackage ../tools/X11/arandr { };
 
-  inherit (callPackages ../servers/nosql/arangodb {
-    stdenv = gcc8Stdenv;
-  }) arangodb_3_3 arangodb_3_4 arangodb_3_5;
-  arangodb = arangodb_3_4;
+  inherit (callPackages ../servers/nosql/arangodb { })
+    arangodb_3_3 arangodb_3_4 arangodb_3_5 arangodb_3_9;
+  arangodb = arangodb_3_9;
 
   arcanist = callPackage ../development/tools/misc/arcanist { php = php74; };
 

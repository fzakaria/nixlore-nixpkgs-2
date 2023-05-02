From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] flottbot: update to version 0.12.0
Date: Tue, 02 May 2023 09:39:58 +0000
Message-ID: <229444.patch.5da5fdf24787@nixpkgs.nixlore.dev>
In-Reply-To: <229444@nixpkgs.nixlore.dev>
References: <229444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229444/commits/5da5fdf247875f424c13951f9b43f0df7d815709
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/flottbot/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/flottbot/default.nix b/pkgs/applications/networking/flottbot/default.nix
index dab5776e08ba..c88586f95f90 100644
--- a/pkgs/applications/networking/flottbot/default.nix
+++ b/pkgs/applications/networking/flottbot/default.nix
@@ -1,16 +1,16 @@
 { lib, buildGoModule, fetchFromGitHub, nixosTests, nix-update-script }:
 buildGoModule rec {
   pname = "flottbot";
-  version = "0.11.0";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "target";
     repo = pname;
     rev = version;
-    sha256 = "ykT719DOgDH+uFyrIF8UNQQwWbf6SkDmEMsjwjjAouQ=";
+    sha256 = "538c2SkyOYmm84yM0svbPeJtSIMHRI6mot8MIP5wBfc=";
   };
 
-  vendorSha256 = "sha256-HbijD5P7ttfek9gFQwXq50cI2rQ1MN3CzRmIk8mLW1g=";
+  vendorSha256 = "sha256-6j1nQBlFqd78v/CNV7ivwYZ5CEzGh+An6xcQr4dAkAs=";
 
   subPackages = [ ];
 
@@ -27,6 +27,5 @@ buildGoModule rec {
     homepage = "https://github.com/target/flottbot";
     license = licenses.asl20;
     maintainers = with maintainers; [ bryanhonof ];
-    platforms = platforms.unix;
   };
 }

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wallutils: 5.11.1 -> 5.12.2
Date: Sat, 01 Oct 2022 03:30:30 +0000
Message-ID: <193832.patch.d0c29e8cd13f@nixpkgs.nixlore.dev>
In-Reply-To: <193832@nixpkgs.nixlore.dev>
References: <193832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193832/commits/d0c29e8cd13f4b87deb22e90b2b48b10722189e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/wallutils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/wallutils/default.nix b/pkgs/tools/graphics/wallutils/default.nix
index 8ab6bba1ef12..b216fdbc2a5a 100644
--- a/pkgs/tools/graphics/wallutils/default.nix
+++ b/pkgs/tools/graphics/wallutils/default.nix
@@ -5,13 +5,13 @@
 
 buildGoPackage rec {
   pname = "wallutils";
-  version = "5.11.1";
+  version = "5.12.2";
 
   src = fetchFromGitHub {
     owner = "xyproto";
     repo = "wallutils";
     rev = version;
-    sha256 = "sha256-FL66HALXsf7shoUKIZp6HORyuxhOfgTrY+PQAe92yk8=";
+    sha256 = "sha256-MZgUQUJmYlfIRoIZvUDhTwSURrCNM0QfRDH2nJzhzEg=";
   };
 
   goPackagePath = "github.com/xyproto/wallutils";

From: "Kevin Tran" <z5164322@unsw.edu.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] digikam: 8.0.0 -> 8.1.0
Date: Thu, 13 Jul 2023 00:00:22 +0000
Message-ID: <243172.patch.f2120bc2bb20@nixpkgs.nixlore.dev>
In-Reply-To: <243172@nixpkgs.nixlore.dev>
References: <243172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243172/commits/f2120bc2bb208d258b453274ca532bc082e6281c
X-GitHub-Login: sledgehammervampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/digikam/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/digikam/default.nix b/pkgs/applications/graphics/digikam/default.nix
index 1b39ca417f1b..ab75938760b3 100644
--- a/pkgs/applications/graphics/digikam/default.nix
+++ b/pkgs/applications/graphics/digikam/default.nix
@@ -60,11 +60,11 @@
 
 mkDerivation rec {
   pname   = "digikam";
-  version = "8.0.0";
+  version = "8.1.0";
 
   src = fetchurl {
     url = "mirror://kde/stable/${pname}/${version}/digiKam-${version}.tar.xz";
-    hash = "sha256-ECxxK2IJ/irId8mx0BnaytrxFa35FVcNJoFgZtFR6Ec=";
+    hash = "sha256-BQPANORF/0JPGKZxXAp6eb5KXgyCs+vEYaIc7DdFpbM=";
   };
 
   nativeBuildInputs = [

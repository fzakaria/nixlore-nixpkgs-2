From: "Steven Kou" <skykinetic@stevenkou.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vivaldi: 5.3.2679.70-1 -> 5.4.2753.33-1
Date: Thu, 11 Aug 2022 15:22:17 +0000
Message-ID: <186111.patch.e611e6d59819@nixpkgs.nixlore.dev>
In-Reply-To: <186111@nixpkgs.nixlore.dev>
References: <186111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186111/commits/e611e6d598191b1f76f9387c1d6b782e53cdb398
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/vivaldi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/vivaldi/default.nix b/pkgs/applications/networking/browsers/vivaldi/default.nix
index 0d59b67c2162..c917ba5d3498 100644
--- a/pkgs/applications/networking/browsers/vivaldi/default.nix
+++ b/pkgs/applications/networking/browsers/vivaldi/default.nix
@@ -20,11 +20,11 @@ let
   vivaldiName = if isSnapshot then "vivaldi-snapshot" else "vivaldi";
 in stdenv.mkDerivation rec {
   pname = "vivaldi";
-  version = "5.3.2679.70-1";
+  version = "5.4.2753.33-1";
 
   src = fetchurl {
     url = "https://downloads.vivaldi.com/${branch}/vivaldi-${branch}_${version}_amd64.deb";
-    sha256 = "0mcq3nbbjw5x2gjah6hbbiv233bxwi68y7nziyqpp9d6nd2pixjn";
+    sha256 = "0bs6324m5l5vmg1x1sj6g3qb1958c5c8z35r87r3rpnv52lqr501";
   };
 
   unpackPhase = ''

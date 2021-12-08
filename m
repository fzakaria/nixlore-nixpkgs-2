From: "Smitty" <me@smitop.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imageworsener: 1.3.3 -> 1.3.4
Date: Wed, 08 Dec 2021 19:07:33 +0000
Message-ID: <149694.patch.7842f1ba082d@nixpkgs.nixlore.dev>
In-Reply-To: <149694@nixpkgs.nixlore.dev>
References: <149694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149694/commits/7842f1ba082de799f2bba0ce822e54e5d4efdd9d
X-GitHub-Login: syvb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates imageworsener to 1.3.4, and adds me as a maintainer.

Update tag:
https://github.com/jsummers/imageworsener/releases/tag/1.3.4
---
 pkgs/tools/graphics/imageworsener/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/graphics/imageworsener/default.nix b/pkgs/tools/graphics/imageworsener/default.nix
index 120643ddde05..126bcfefc80d 100644
--- a/pkgs/tools/graphics/imageworsener/default.nix
+++ b/pkgs/tools/graphics/imageworsener/default.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "imageworsener";
-  version = "1.3.3";
+  version = "1.3.4";
 
   src = fetchurl {
     url = "https://entropymine.com/${pname}/${pname}-${version}.tar.gz";
-    sha256 = "099ymaqk7gj0plmdx7fxabbdx2n03d25r00ly0vf6cx37mgnwjvw";
+    sha256 = "1dhjhlfrdng50dxxd306adzm54ir62pz99h4v0yi6rg56nxv5q5s";
   };
 
   postPatch = ''
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     homepage = "https://entropymine.com/imageworsener/";
     changelog = "https://github.com/jsummers/${pname}/blob/${version}/changelog.txt";
     license = licenses.mit;
-    maintainers = with maintainers; [ emily ];
+    maintainers = with maintainers; [ emily smitop ];
     platforms = platforms.all;
   };
 }

From: "Tristan Pinaudeau" <tristan@tic.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Update pkgs/development/tools/mdfmt/default.nix
Date: Tue, 23 Aug 2022 15:35:35 +0000
Message-ID: <188040.patch.d1237874831d@nixpkgs.nixlore.dev>
In-Reply-To: <188040@nixpkgs.nixlore.dev>
References: <188040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188040/commits/d1237874831d485c099607bf59a5044fd8113359
X-GitHub-Login: 0b11stan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/tools/mdfmt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/mdfmt/default.nix b/pkgs/development/tools/mdfmt/default.nix
index 1a37725161bd..919dedb7c063 100644
--- a/pkgs/development/tools/mdfmt/default.nix
+++ b/pkgs/development/tools/mdfmt/default.nix
@@ -10,7 +10,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "moorereason";
     repo = "mdfmt";
-    rev = "v${version}";
+    rev = "29e3d55cbe5af4cfc31b172aed1d69b9a5a22c5b";
     sha256 = "122k9rjm4g0cksgg1pywm3q64qhgvyq2275mrszjcp4ry15kpd74";
   };
 

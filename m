From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/48] python3Packages.homematicip: fix src hash
Date: Fri, 06 Aug 2021 23:18:27 +0000
Message-ID: <132946.patch.a2208fd6aad4@nixpkgs.nixlore.dev>
In-Reply-To: <132946@nixpkgs.nixlore.dev>
References: <132946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132946/commits/a2208fd6aad41298a9abdf737b01a9c5bc48b510
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hash mismatch in fixed-output derivation '/nix/store/fyi1hssgkvycql9vcmwcl5w6p03r2m3n-source':
  wanted: sha256:1jfx1ar8gvpp1jkx8p1bnrh4r8ys8j9lc8lzbh2xv7zdbdq5zxh2
  got:    sha256:008snxx9ijpi1zr1pi1v4a6g74j821hyw0khs9lmi08v2mcabm36
---
 pkgs/development/python-modules/homematicip/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/homematicip/default.nix b/pkgs/development/python-modules/homematicip/default.nix
index 9c15cecf5ef3..e6759f498a32 100644
--- a/pkgs/development/python-modules/homematicip/default.nix
+++ b/pkgs/development/python-modules/homematicip/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "coreGreenberet";
     repo = "homematicip-rest-api";
     rev = version;
-    sha256 = "sha256-AvZfcFvtn90FXJ8iRpNE2qNMYLYrXNSnDPfuh7IK3ck=";
+    sha256 = "008snxx9ijpi1zr1pi1v4a6g74j821hyw0khs9lmi08v2mcabm36";
   };
 
   propagatedBuildInputs = [

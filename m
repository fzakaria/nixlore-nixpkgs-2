From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.uproot: 4.3.5 -> 4.3.6
Date: Thu, 06 Oct 2022 08:33:11 +0000
Message-ID: <194724.patch.274d2053ed6e@nixpkgs.nixlore.dev>
In-Reply-To: <194724@nixpkgs.nixlore.dev>
References: <194724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194724/commits/274d2053ed6e5458f8b76a638fec03afae749248
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uproot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uproot/default.nix b/pkgs/development/python-modules/uproot/default.nix
index 81a6cf99da0b..4745546aad7c 100644
--- a/pkgs/development/python-modules/uproot/default.nix
+++ b/pkgs/development/python-modules/uproot/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "uproot";
-  version = "4.3.5";
+  version = "4.3.6";
 
   # fetch from github for tests
   src = fetchFromGitHub {
     owner = "scikit-hep";
     repo = "uproot4";
     rev = "refs/tags/v${version}";
-    sha256 = "sha256-oAL4FjrNNm7xCQq275pnY/UjfAxRWgLgYBS/lCq+uwE=";
+    sha256 = "sha256-Te4D2tHVD5fD8DH2njjQMGnTUvLQdcGBzApklnGn6g8=";
   };
 
   propagatedBuildInputs = [

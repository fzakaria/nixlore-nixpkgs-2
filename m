From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdal: 2.4.3 -> 2.5.0
Date: Fri, 13 Jan 2023 22:35:16 +0000
Message-ID: <210588.patch.75b2e1244f7c@nixpkgs.nixlore.dev>
In-Reply-To: <210588@nixpkgs.nixlore.dev>
References: <210588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210588/commits/75b2e1244f7cad33a561f8ba49dda83d542d7c07
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pdal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pdal/default.nix b/pkgs/development/libraries/pdal/default.nix
index 16f9fb2e1a2d..6efa1c6ec7c9 100644
--- a/pkgs/development/libraries/pdal/default.nix
+++ b/pkgs/development/libraries/pdal/default.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pdal";
-  version = "2.4.3";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "PDAL";
     repo = "PDAL";
     rev = version;
-    sha256 = "sha256-9TQlhuGSTnHsTlJos9Hwnyl1CxI0tXLZdqsaGdp6WIE=";
+    hash = "sha256-wM9gV6VcTzWxQBb0+7mhGcKJ06xFu8dmBGptS0mSP9Y=";
   };
 
   nativeBuildInputs = [

From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] help2man: 1.48.1 -> 1.48.3
Date: Wed, 28 Apr 2021 14:01:14 +0000
Message-ID: <121030.patch.2c172b03d373@nixpkgs.nixlore.dev>
In-Reply-To: <121030@nixpkgs.nixlore.dev>
References: <121030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121030/commits/2c172b03d373be3d946d3a44c6f365b032d1d357
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/help2man/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/help2man/default.nix b/pkgs/development/tools/misc/help2man/default.nix
index 4a205268c269..20babcf285b6 100644
--- a/pkgs/development/tools/misc/help2man/default.nix
+++ b/pkgs/development/tools/misc/help2man/default.nix
@@ -6,11 +6,11 @@
 # files.
 
 stdenv.mkDerivation rec {
-  name = "help2man-1.48.1";
+  name = "help2man-1.48.3";
 
   src = fetchurl {
     url = "mirror://gnu/help2man/${name}.tar.xz";
-    sha256 = "sha256-3op0dAvQWGRlZ7kqtOzeudqfGgfMfE9gejwU3TjRB5k=";
+    sha256 = "sha256-g2H/PGQ/vTkQZOl+X1RZLKKLiA6v+/Vmpo4K2ADRqKw=";
   };
 
   nativeBuildInputs = [ gettext perlPackages.LocaleGettext ];

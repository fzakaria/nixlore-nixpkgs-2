From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] json-fortran: 9.3.1 -> 10.0.0
Date: Sun, 13 Dec 2026 22:36:21 +0000
Message-ID: <602098.patch.ca4288e34847@nixpkgs.nixlore.dev>
In-Reply-To: <602098@nixpkgs.nixlore.dev>
References: <602098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602098/commits/ca4288e34847cddc81150999c30e3469f8ab003b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json-fortran/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/js/json-fortran/package.nix b/pkgs/by-name/js/json-fortran/package.nix
index 9249ccff0824..80dd165d4664 100644
--- a/pkgs/by-name/js/json-fortran/package.nix
+++ b/pkgs/by-name/js/json-fortran/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "json-fortran";
-  version = "9.3.1";
+  version = "10.0.0";
 
   src = fetchFromGitHub {
     owner = "jacobwilliams";
     repo = "json-fortran";
     rev = finalAttrs.version;
-    hash = "sha256-anPasaS4Kq8r6P7EgrQ3auwvSylq/a/ZO1XhYw6zAU4=";
+    hash = "sha256-XEOcV+UAHYflHzjXDaboZX6xl1UJLYPXM7BhLp67ZH8=";
   };
 
   nativeBuildInputs = [

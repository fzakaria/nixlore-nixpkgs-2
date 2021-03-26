From: "Dominic Steinitz" <dominic@steinitz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix https://github.com/NixOS/nixpkgs/issues/117715
Date: Fri, 26 Mar 2021 18:22:19 +0000
Message-ID: <117716.patch.9eb60bee0e6d@nixpkgs.nixlore.dev>
In-Reply-To: <117716@nixpkgs.nixlore.dev>
References: <117716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117716/commits/9eb60bee0e6d30025b74ed1c9e87108a5798019e
X-GitHub-Login: idontgetoutmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/R/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
index 331faa6b1479..7f238cc1cd9c 100644
--- a/pkgs/applications/science/math/R/default.nix
+++ b/pkgs/applications/science/math/R/default.nix
@@ -51,6 +51,7 @@ stdenv.mkDerivation rec {
       --with-readline
       --with-tcltk --with-tcl-config="${tcl}/lib/tclConfig.sh" --with-tk-config="${tk}/lib/tkConfig.sh"
       --with-cairo
+      --without-x
       --with-libpng
       --with-jpeglib
       --with-libtiff

From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.xmlm: update license to isc
Date: Mon, 21 Mar 2022 11:31:22 +0000
Message-ID: <165098.patch.69ae199c139c@nixpkgs.nixlore.dev>
In-Reply-To: <165098@nixpkgs.nixlore.dev>
References: <165098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165098/commits/69ae199c139c95c6968b69afc3782982dc194211
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/xmlm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/xmlm/default.nix b/pkgs/development/ocaml-modules/xmlm/default.nix
index 820b0d96eaed..0d3e3a8639b6 100644
--- a/pkgs/development/ocaml-modules/xmlm/default.nix
+++ b/pkgs/development/ocaml-modules/xmlm/default.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
     homepage = webpage;
     platforms = ocaml.meta.platforms or [];
     maintainers = [ maintainers.vbgl ];
-    license = licenses.bsd3;
+    license = licenses.isc;
   };
 }

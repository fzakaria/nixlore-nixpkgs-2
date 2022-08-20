From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocaml_extlib: 1.7.8 -> 1.7.9
Date: Sat, 20 Aug 2022 23:04:40 +0000
Message-ID: <187654.patch.0709aadb061b@nixpkgs.nixlore.dev>
In-Reply-To: <187654@nixpkgs.nixlore.dev>
References: <187654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187654/commits/0709aadb061b82839b6773b4547028b86e97b59a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/extlib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/extlib/default.nix b/pkgs/development/ocaml-modules/extlib/default.nix
index 7baee7a6032a..9b695b6e4008 100644
--- a/pkgs/development/ocaml-modules/extlib/default.nix
+++ b/pkgs/development/ocaml-modules/extlib/default.nix
@@ -5,11 +5,11 @@
 
 stdenv.mkDerivation rec {
   pname = "ocaml${ocaml.version}-extlib";
-  version = "1.7.8";
+  version = "1.7.9";
 
   src = fetchurl {
     url = "https://ygrek.org/p/release/ocaml-extlib/extlib-${version}.tar.gz";
-    sha256 = "0npq4hq3zym8nmlyji7l5cqk6drx2rkcx73d60rxqh5g8dla8p4k";
+    sha256 = "sha256-WN5N3gFt6wC08zlWq5aXKC9OYHxkUuPTj44RZAX/zcs=";
   };
 
   nativeBuildInputs = [ ocaml findlib cppo ];

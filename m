From: "Jichao Ouyang" <oyanglulu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] mdbook-plantuml: update description format
Date: Thu, 04 Nov 2021 10:13:50 +0000
Message-ID: <144594.patch.8dc669a9bdcb@nixpkgs.nixlore.dev>
In-Reply-To: <144594@nixpkgs.nixlore.dev>
References: <144594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144594/commits/8dc669a9bdcb4252fb519784a1d60569aa7999d7
X-GitHub-Login: jcouyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/text/mdbook-plantuml/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/text/mdbook-plantuml/default.nix b/pkgs/tools/text/mdbook-plantuml/default.nix
index 9ded4e4c124b..1693767deb6e 100644
--- a/pkgs/tools/text/mdbook-plantuml/default.nix
+++ b/pkgs/tools/text/mdbook-plantuml/default.nix
@@ -20,8 +20,7 @@ rustPlatform.buildRustPackage rec {
     ++ lib.optionals stdenv.isDarwin [ CoreServices ];
 
   meta = with lib; {
-    description =
-      "mdBook preprocessor to render PlantUML diagrams to png images in the book output directory.";
+    description = "mdBook preprocessor to render PlantUML diagrams to png images in the book output directory";
     homepage = "https://github.com/sytsereitsma/mdbook-plantuml";
     license = [ licenses.mit ];
     maintainers = with maintainers; [ jcouyang ];

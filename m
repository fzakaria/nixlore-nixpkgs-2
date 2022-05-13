From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.reperf: add printbox-text to propagatedBuildInputs
Date: Fri, 13 May 2022 13:10:39 +0000
Message-ID: <172864.patch.8591ccb564b0@nixpkgs.nixlore.dev>
In-Reply-To: <172864@nixpkgs.nixlore.dev>
References: <172864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172864/commits/8591ccb564b0f7a7eb48c783415576f340ac9360
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/reperf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/reperf/default.nix b/pkgs/development/ocaml-modules/reperf/default.nix
index bcae9dc695cf..6ec05a861498 100644
--- a/pkgs/development/ocaml-modules/reperf/default.nix
+++ b/pkgs/development/ocaml-modules/reperf/default.nix
@@ -17,7 +17,7 @@ buildDunePackage rec {
 
   nativeBuildInputs = [ reason ];
 
-  buildInputs = [
+  propagatedBuildInputs = [
     printbox-text
   ];
 

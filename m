From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.biocaml: use Dune 3
Date: Sat, 11 Feb 2023 12:51:32 +0000
Message-ID: <215824.patch.b96ced6d9ae5@nixpkgs.nixlore.dev>
In-Reply-To: <215824@nixpkgs.nixlore.dev>
References: <215824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215824/commits/b96ced6d9ae5992460747c03b9096bf5695a158b
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/biocaml/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/ocaml-modules/biocaml/default.nix b/pkgs/development/ocaml-modules/biocaml/default.nix
index 006316295e49..5fa482acc6d4 100644
--- a/pkgs/development/ocaml-modules/biocaml/default.nix
+++ b/pkgs/development/ocaml-modules/biocaml/default.nix
@@ -8,6 +8,7 @@ buildDunePackage rec {
   version = "0.11.2";
 
   minimalOCamlVersion = "4.11";
+  duneVersion = "3";
 
   src = fetchFromGitHub {
     owner = "biocaml";

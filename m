From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mec: Use dune 3
Date: Fri, 21 Oct 2022 08:29:13 +0000
Message-ID: <197039.patch.591569be4110@nixpkgs.nixlore.dev>
In-Reply-To: <197039@nixpkgs.nixlore.dev>
References: <197039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197039/commits/591569be41107150a67d09fdb4673c51882e914b
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mec/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/ocaml-modules/mec/default.nix b/pkgs/development/ocaml-modules/mec/default.nix
index 8381cf821ed3..9811c502596d 100644
--- a/pkgs/development/ocaml-modules/mec/default.nix
+++ b/pkgs/development/ocaml-modules/mec/default.nix
@@ -10,6 +10,8 @@ buildDunePackage rec {
     sha256 = "sha256-uIcGj/exSfuuzsv6C/bnJXpYRu3OY3dcKMW/7+qwi2U=";
   };
 
+  duneVersion = "3";
+
   minimalOCamlVersion = "4.12";
 
   propagatedBuildInputs = [

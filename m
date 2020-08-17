From: "Kye W. Shi" <kwshi@hmc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.containers: 2.7 -> 3.0
Date: Mon, 17 Aug 2020 05:18:59 +0000
Message-ID: <95648.patch.02ecb2881a12@nixpkgs.nixlore.dev>
In-Reply-To: <95648@nixpkgs.nixlore.dev>
References: <95648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95648/commits/02ecb2881a12449c0e51781f40b815637e4c8137
X-GitHub-Login: kwshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/containers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/containers/default.nix b/pkgs/development/ocaml-modules/containers/default.nix
index 16bad5a5ec40..4ce2cb513edf 100644
--- a/pkgs/development/ocaml-modules/containers/default.nix
+++ b/pkgs/development/ocaml-modules/containers/default.nix
@@ -4,14 +4,14 @@
 }:
 
 buildDunePackage rec {
-  version = "2.7";
+  version = "3.0";
   pname = "containers";
 
   src = fetchFromGitHub {
     owner = "c-cube";
     repo = "ocaml-containers";
     rev = "v${version}";
-    sha256 = "1nsxfgn1g1vpqihb9gd6gsab0bcm70nf9z84cp441c8wsc57hi6a";
+    sha256 = "0c75d5csgc68qqbsdz4279nlin111zrjbg4d47k32ska28myvpqn";
   };
 
   buildInputs = [ iter ];

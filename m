From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.lame: 0.3.6 -> 0.3.7
Date: Thu, 31 Aug 2023 17:43:23 +0000
Message-ID: <252607.patch.acf53d31d64c@nixpkgs.nixlore.dev>
In-Reply-To: <252607@nixpkgs.nixlore.dev>
References: <252607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252607/commits/acf53d31d64c1a556563376a46cdb95827ac3b78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lame/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lame/default.nix b/pkgs/development/ocaml-modules/lame/default.nix
index 5d65bb95101c8..2e23a3715dac6 100644
--- a/pkgs/development/ocaml-modules/lame/default.nix
+++ b/pkgs/development/ocaml-modules/lame/default.nix
@@ -2,7 +2,7 @@
 
 buildDunePackage rec {
   pname = "lame";
-  version = "0.3.6";
+  version = "0.3.7";
 
   minimalOCamlVersion = "4.06";
 
@@ -10,7 +10,7 @@ buildDunePackage rec {
     owner = "savonet";
     repo = "ocaml-lame";
     rev = "v${version}";
-    sha256 = "sha256-oRxP1OM0pGdz8CB+ou7kbbrNaB1x9z9KTfciLsivFnI=";
+    sha256 = "sha256-/ZzoGFQQrBf17TaBPSFDQ1yHaQnva56YLmscOacrKBI=";
   };
 
   nativeBuildInputs = [ pkg-config ];

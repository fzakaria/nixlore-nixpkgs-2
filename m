From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.bls12-381: 4.0.0 -> 5.0.0
Date: Mon, 24 Oct 2022 07:56:54 +0000
Message-ID: <197508.patch.af0f1709f4f1@nixpkgs.nixlore.dev>
In-Reply-To: <197508@nixpkgs.nixlore.dev>
References: <197508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197508/commits/af0f1709f4f1e2ac007491caff506bcc610b903c
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/bls12-381/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/bls12-381/default.nix b/pkgs/development/ocaml-modules/bls12-381/default.nix
index 720f5b7a1069..ed2fbeb3158a 100644
--- a/pkgs/development/ocaml-modules/bls12-381/default.nix
+++ b/pkgs/development/ocaml-modules/bls12-381/default.nix
@@ -4,12 +4,12 @@
 
 buildDunePackage rec {
   pname = "bls12-381";
-  version = "4.0.0";
+  version = "5.0.0";
   src = fetchFromGitLab {
     owner = "dannywillems";
     repo = "ocaml-bls12-381";
     rev = version;
-    sha256 = "sha256-K9AsYUAUdk4XnspUalJKX5kycDFwO8PZx4bGaD3qZv8=";
+    sha256 = "sha256-Hy/I+743HSToZgGPFFiAbx7nrybHsE2PwycDsu3DuHM=";
   };
 
   minimalOCamlVersion = "4.08";

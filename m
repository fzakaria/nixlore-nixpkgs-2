From: "Arijit Basu" <sayanarijit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xplr: 0.10.1 -> 0.11.1
Date: Mon, 24 May 2021 11:16:43 +0000
Message-ID: <124249.patch.6b0d3de62067@nixpkgs.nixlore.dev>
In-Reply-To: <124249@nixpkgs.nixlore.dev>
References: <124249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124249/commits/6b0d3de6206735d29e70cec897a0963decb5ebaa
X-GitHub-Login: sayanarijit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xplr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/xplr/default.nix b/pkgs/applications/misc/xplr/default.nix
index 56553a80e912..11b2f369936e 100644
--- a/pkgs/applications/misc/xplr/default.nix
+++ b/pkgs/applications/misc/xplr/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "xplr";
-  version = "0.10.1";
+  version = "0.11.1";
 
   src = fetchCrate {
     inherit pname version;
-    sha256 = "17x514pwbkzkkrd47a66a4iz3bxrxvm8hk5hphsfbhgzqfnf9iy7";
+    sha256 = "04bczvs0n1mpfrqd9fxjy9hmiddzdsbh8pav7mb56wqxxdaarwni";
   };
 
   buildInputs = lib.optional stdenv.isDarwin libiconv;
 
-  cargoSha256 = "03y2fk174rdjvw8wdzwc0hhj0zqwpap7qcga51yhq877rgyxbxir";
+  cargoSha256 = "1lpnkyvsyz4j2wikjvrh1v5mnzx4sv3m9brxp8km5mrryhiqp22s";
 
   meta = with lib; {
     description = "A hackable, minimal, fast TUI file explorer";

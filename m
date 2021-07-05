From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-generate: 0.6.1 -> 0.11.0
Date: Mon, 05 Jul 2021 17:11:54 +0000
Message-ID: <129345.patch.43b4bc8c609f@nixpkgs.nixlore.dev>
In-Reply-To: <129345@nixpkgs.nixlore.dev>
References: <129345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129345/commits/43b4bc8c609f1107f9e5f97842f40f217b318891
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/development/tools/rust/cargo-generate/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-generate/default.nix b/pkgs/development/tools/rust/cargo-generate/default.nix
index 0b385269522f..1eec018a156c 100644
--- a/pkgs/development/tools/rust/cargo-generate/default.nix
+++ b/pkgs/development/tools/rust/cargo-generate/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-generate";
-  version = "0.6.1";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "ashleygwilliams";
     repo = "cargo-generate";
     rev = "v${version}";
-    sha256 = "0mclrkp3rbm9cs5g2x6k8dhbhdq53db16kfr3p07zb5iiyksvk5g";
+    sha256 = "1w5vfifajp0aj7hw4mmvdb5g9zir7fs26z0fy8bsz9xz20bspkfk";
   };
 
-  cargoSha256 = "0pyfrd7cf6g71v660vk0q2wgwa4ga0ljwf5dzcszrgsjay3nnl7f";
+  cargoSha256 = "1l843xssrb6liimxipll4mbn2rlfypsqfmvisx1k15ysbgjcf96p";
 
   nativeBuildInputs = [ pkg-config ];
 

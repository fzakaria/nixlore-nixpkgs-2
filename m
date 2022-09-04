From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cargo-public-api: 0.16.0 -> 0.17.0
Date: Sun, 04 Sep 2022 12:42:42 +0000
Message-ID: <189723.patch.4d8b3b93cd02@nixpkgs.nixlore.dev>
In-Reply-To: <189723@nixpkgs.nixlore.dev>
References: <189723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189723/commits/4d8b3b93cd02e52e305a9b229076b0c986d8c551
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/development/tools/rust/cargo-public-api/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-public-api/default.nix b/pkgs/development/tools/rust/cargo-public-api/default.nix
index fceea6d879e1..f5638d2043cb 100644
--- a/pkgs/development/tools/rust/cargo-public-api/default.nix
+++ b/pkgs/development/tools/rust/cargo-public-api/default.nix
@@ -8,14 +8,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-public-api";
-  version = "0.16.0";
+  version = "0.17.0";
 
   src = fetchCrate {
     inherit pname version;
-    sha256 = "sha256-5nGRVZiLSo/hCbwOnGN2jwbTIkVM6I50x1UDIOgplc8=";
+    sha256 = "sha256-NwWoF7VkCy+9/8xwaIhR7763JGtC3UheuJdj/FtGzMg=";
   };
 
-  cargoSha256 = "sha256-nf+BuWv5sg9nTzyXho1/khzM5hYeoq3bnUibPM/qflE=";
+  cargoSha256 = "sha256-HFTGtDS4dWzt0q2iC0qgby4fDvnoaNd+Y1eKzhwb3Hs=";
 
   nativeBuildInputs = [ pkg-config ];
 

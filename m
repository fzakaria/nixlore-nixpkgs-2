From: "Alex M" <alexmgit@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flip-link: 0.1.3 -> 0.1.4
Date: Wed, 23 Jun 2021 14:13:41 +0000
Message-ID: <127908.patch.c5f9da3fa879@nixpkgs.nixlore.dev>
In-Reply-To: <127908@nixpkgs.nixlore.dev>
References: <127908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127908/commits/c5f9da3fa8795a22463d15e2c4d8a97a7d071802
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/flip-link/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/flip-link/default.nix b/pkgs/development/tools/flip-link/default.nix
index 697e4fb35369..70e87fb4fed7 100644
--- a/pkgs/development/tools/flip-link/default.nix
+++ b/pkgs/development/tools/flip-link/default.nix
@@ -2,16 +2,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "flip-link";
-  version = "0.1.3";
+  version = "0.1.4";
 
   src = fetchFromGitHub {
     owner = "knurling-rs";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0x6l5aps0aryf3iqiyk969zrq77bm95jvm6f0f5vqqqizxjd3yfl";
+    sha256 = "00czgxqvym11fi9z79b7awdcgqwxrpna39giarzvyfdc5rciqk9c";
   };
 
-  cargoSha256 = "13rgpbwaz2b928rg15lbaszzjymph54pwingxpszp5paihx4iayr";
+  cargoSha256 = "1p3y8f8psy1n6m4w3f23xgg7wmalhyf6nc7nbq4iwc1dkcblqq7i";
 
   buildInputs = lib.optional stdenv.isDarwin libiconv;
 

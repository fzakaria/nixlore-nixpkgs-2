From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-vet: 0.10.4 -> 0.10.5
Date: Sun, 13 Dec 2026 03:37:46 +0000
Message-ID: <601660.patch.05edf18449a9@nixpkgs.nixlore.dev>
In-Reply-To: <601660@nixpkgs.nixlore.dev>
References: <601660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601660/commits/05edf18449a9d2fccace104017d9de61a0cddcaa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-vet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-vet/package.nix b/pkgs/by-name/ca/cargo-vet/package.nix
index 596ee0144e96..67a1c606e4af 100644
--- a/pkgs/by-name/ca/cargo-vet/package.nix
+++ b/pkgs/by-name/ca/cargo-vet/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-vet";
-  version = "0.10.4";
+  version = "0.10.5";
 
   src = fetchFromGitHub {
     owner = "mozilla";
     repo = "cargo-vet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pib5HI2rdMFZOo8+QvCZTxBAcgjZh4MoBAmc0AsBfFg=";
+    hash = "sha256-b2wVoaxP2yP+QJX42WM7rgfkNCIfG+GGCTtjG8FhQ9c=";
   };
 
-  cargoHash = "sha256-epJWvKJ6Ks3eBfL+Ve9XydrJN+ses8J3OO2jld2PBag=";
+  cargoHash = "sha256-z/7EhCnyuhZfVhJZPBa4EDKKe0o7RppNTWYRYrp4z1o=";
 
   # the test_project tests require internet access
   checkFlags = [ "--skip=test_project" ];

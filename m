From: "Joshua Gilman" <joshuagilman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maturin: 0.12.9 -> 0.12.16
Date: Mon, 16 May 2022 22:51:04 +0000
Message-ID: <173323.patch.8d7ffd6ee8c8@nixpkgs.nixlore.dev>
In-Reply-To: <173323@nixpkgs.nixlore.dev>
References: <173323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173323/commits/8d7ffd6ee8c8f4521c9c32457bf2a157b536267a
X-GitHub-Login: jmgilman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/maturin/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/maturin/default.nix b/pkgs/development/tools/rust/maturin/default.nix
index 204654eb0e78..06cdb252e0b2 100644
--- a/pkgs/development/tools/rust/maturin/default.nix
+++ b/pkgs/development/tools/rust/maturin/default.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "maturin";
-  version = "0.12.9";
+  version = "0.12.16";
 
   src = fetchFromGitHub {
     owner = "PyO3";
     repo = "maturin";
     rev = "v${version}";
-    hash = "sha256-FskCBviLl1yafPOlsp/IjaEOlGUuWLcGlxDrNA/qf8k=";
+    hash = "sha256-MWkrDvXNgo68bSCe9xpNfSilrw+aY+cfkdZI6bnbROU=";
   };
 
-  cargoHash = "sha256-zakSQptKK/X/8MDJxRUHTDIGPh77cq5PrOmPEneD0YM=";
+  cargoHash = "sha256-lsfe+Uph0zalrfFsg+hmhQ+vWlDo5Q58q10ux5gasq4=";
 
   nativeBuildInputs = [ pkg-config ];
 

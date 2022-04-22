From: "Derek Kulinski" <d@kulinski.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maturin: 0.12.9 -> 0.12.12
Date: Fri, 22 Apr 2022 23:21:40 +0000
Message-ID: <169869.patch.d5f56ab0f91f@nixpkgs.nixlore.dev>
In-Reply-To: <169869@nixpkgs.nixlore.dev>
References: <169869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169869/commits/d5f56ab0f91fefe4b82dd32a78b56f4e45797675
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/maturin/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/maturin/default.nix b/pkgs/development/tools/rust/maturin/default.nix
index 204654eb0e78..784227274f11 100644
--- a/pkgs/development/tools/rust/maturin/default.nix
+++ b/pkgs/development/tools/rust/maturin/default.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "maturin";
-  version = "0.12.9";
+  version = "0.12.12";
 
   src = fetchFromGitHub {
     owner = "PyO3";
     repo = "maturin";
     rev = "v${version}";
-    hash = "sha256-FskCBviLl1yafPOlsp/IjaEOlGUuWLcGlxDrNA/qf8k=";
+    hash = "sha256-Cx6cnGxS5Ly7Qp3VhVUwqtp0X7Y77CQgolaytPTKf5M=";
   };
 
-  cargoHash = "sha256-zakSQptKK/X/8MDJxRUHTDIGPh77cq5PrOmPEneD0YM=";
+  cargoHash = "sha256-DAd5JVblqw2T75kAGU+TZqhRqFOJ80GyT+MxjSoIccs=";
 
   nativeBuildInputs = [ pkg-config ];
 

From: "cameronfyfe" <cameron.j.fyfe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-rust: 3.1.0 -> 3.2.0
Date: Fri, 26 May 2023 14:54:49 +0000
Message-ID: <234233.patch.362e356c7156@nixpkgs.nixlore.dev>
In-Reply-To: <234233@nixpkgs.nixlore.dev>
References: <234233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234233/commits/362e356c71564883ffaa94c49a97be5d6a10bac7
X-GitHub-Login: cameronfyfe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/protoc-gen-rust/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/protoc-gen-rust/default.nix b/pkgs/development/tools/protoc-gen-rust/default.nix
index 4ddc2fdb8c65..7a1dcb4b3e48 100644
--- a/pkgs/development/tools/protoc-gen-rust/default.nix
+++ b/pkgs/development/tools/protoc-gen-rust/default.nix
@@ -6,15 +6,15 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "protoc-gen-rust";
-  version = "3.1.0";
+  version = "3.2.0";
 
   src = fetchCrate {
     inherit version;
     pname = "protobuf-codegen";
-    sha256 = "sha256-DaydUuENqmN812BgQmpewRPhkq9lT6+g+VPuytLc25Y=";
+    sha256 = "sha256-9Rf7GI/qxoqlISD169TJwUVAdJn8TpxTXDNxiQra2UY=";
   };
 
-  cargoSha256 = "sha256-kzc2Wd+Y3mNmOHxRj5R1LIbvXz5NyGcRnz2e0jdfdPg=";
+  cargoSha256 = "sha256-i1ZIEbU6tw7xA1w+ffD/h1HIkOwVep9wQJys9Bydvv0=";
 
   cargoBuildFlags = ["--bin" pname];
 

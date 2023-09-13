From: "Michael Hanley" <me@hanleym.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] surrealdb: 1.0.0-beta.11 -> 1.0.0-beta.12
Date: Wed, 13 Sep 2023 03:53:57 +0000
Message-ID: <254876.patch.90570700a075@nixpkgs.nixlore.dev>
In-Reply-To: <254876@nixpkgs.nixlore.dev>
References: <254876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254876/commits/90570700a07527d6bb46cd1543b79ba6b2a96627
X-GitHub-Login: hanleym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/surrealdb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/nosql/surrealdb/default.nix b/pkgs/servers/nosql/surrealdb/default.nix
index dbc0310fc3c2..ea569ada9516 100644
--- a/pkgs/servers/nosql/surrealdb/default.nix
+++ b/pkgs/servers/nosql/surrealdb/default.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "surrealdb";
-  version = "1.0.0-beta.11";
+  version = "1.0.0-beta.12";
 
   src = fetchFromGitHub {
     owner = "surrealdb";
     repo = "surrealdb";
     rev = "v${version}";
-    hash = "sha256-y2oZ9zqWkc//Dc6eIvDiEjG8FZf1hMS+dDOVaFDT3Jk=";
+    hash = "sha256-9/TwhLoWQTwKlm+NqiRc3L2UTfKTM4opq5/i87yJNvM=";
   };
 
-  cargoHash = "sha256-rPROcDjQTxwB+Pcv2quE9z1FK5irPRDdmfviY0GoTx4=";
+  cargoHash = "sha256-whMWB8WDSlVxElNKEdx4tol6qdGRZGlUaQg+xsOYZyM=";
 
   # error: linker `aarch64-linux-gnu-gcc` not found
   postPatch = ''

From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] upki: 1.0.4 -> 1.0.5
Date: Sun, 13 Dec 2026 06:44:15 +0000
Message-ID: <601715.patch.2ca35a6a3807@nixpkgs.nixlore.dev>
In-Reply-To: <601715@nixpkgs.nixlore.dev>
References: <601715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601715/commits/2ca35a6a3807c1228222676161df56ef21af2795
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upki/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/up/upki/package.nix b/pkgs/by-name/up/upki/package.nix
index 1a17f3d2fdc4..805b93c88c3e 100644
--- a/pkgs/by-name/up/upki/package.nix
+++ b/pkgs/by-name/up/upki/package.nix
@@ -18,17 +18,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "upki";
-  version = "1.0.4";
+  version = "1.0.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rustls";
     repo = "upki";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pFrk/TcJ6AjqZ8NbyIdF5e+wesl8TXEUPsNCigKPJ3M=";
+    hash = "sha256-oelZMUw3dTAoPSf7kIXpQy5/BOb3DP20CCKb7+HCu0g=";
   };
 
-  cargoHash = "sha256-vCiZTh5Xd/0EXhOlPn+CeqxX7flt4IehPL1NqUmWCyY=";
+  cargoHash = "sha256-oEiIfbKZ6YDf63U/almypA1oMHrgMYiaAprK77oFfaQ=";
 
   cargoBuildFlags = [
     "--package=upki-cli"

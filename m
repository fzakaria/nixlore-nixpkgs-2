From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] tremor-rs: format
Date: Fri, 12 Mar 2021 19:00:04 +0000
Message-ID: <116085.patch.9a271cd79cc7@nixpkgs.nixlore.dev>
In-Reply-To: <116085@nixpkgs.nixlore.dev>
References: <116085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116085/commits/9a271cd79cc757ffc13a5c9697a876134fd18498
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tremor-rs/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/tremor-rs/default.nix b/pkgs/tools/misc/tremor-rs/default.nix
index 0db042120cad..fb1268acc6fa 100644
--- a/pkgs/tools/misc/tremor-rs/default.nix
+++ b/pkgs/tools/misc/tremor-rs/default.nix
@@ -33,8 +33,7 @@ rustPlatform.buildRustPackage rec {
   cargoBuildFlags = [ "--all" ];
 
   meta = with lib; {
-    description =
-      "Early stage event processing system for unstructured data with rich support for structural pattern matching, filtering and transformation";
+    description = "Early stage event processing system for unstructured data with rich support for structural pattern matching, filtering and transformation";
     homepage = "https://www.tremor.rs/";
     license = licenses.asl20;
     platforms = [ "x86_64-linux" ];

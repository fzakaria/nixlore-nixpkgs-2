From: "SnO2WMaN" <me@sno2wman.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] killport: 0.8.0 -> 0.9.0
Date: Sat, 27 May 2023 05:28:56 +0000
Message-ID: <234362.patch.decb072d3781@nixpkgs.nixlore.dev>
In-Reply-To: <234362@nixpkgs.nixlore.dev>
References: <234362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234362/commits/decb072d37813bb3e37246530a0aa7656829c70f
X-GitHub-Login: SnO2WMaN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/killport/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/killport/default.nix b/pkgs/tools/misc/killport/default.nix
index 4a13e4232293..44484c17ef58 100644
--- a/pkgs/tools/misc/killport/default.nix
+++ b/pkgs/tools/misc/killport/default.nix
@@ -5,14 +5,14 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "killport";
-  version = "0.8.0";
+  version = "0.9.0";
 
   src = fetchCrate {
     inherit pname version;
-    hash = "sha256-ip7Ndy4i4P6n20COfSL/EtG1Y+xoab8Gox4gcNHH1/o=";
+    hash = "sha256-aGnjLgDn86OUFQGj7K7+DUSGJuNEIL52yXJz/Mt5DT0=";
   };
 
-  cargoHash = "sha256-M4riyvGueCQDKOj+lgYPm2lZ8UjCp1y/SyG692vZbS4=";
+  cargoHash = "sha256-Z3+hqssm5g7rl3XCnrmjuPhsG8E0Yc2Qg8/mjGlnaT4=";
 
   nativeBuildInputs = [ rustPlatform.bindgenHook ];
 

From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-expand: 1.0.53 -> 1.0.55
Date: Sat, 24 Jun 2023 23:30:24 +0000
Message-ID: <239657.patch.db68c9d3cf4d@nixpkgs.nixlore.dev>
In-Reply-To: <239657@nixpkgs.nixlore.dev>
References: <239657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239657/commits/db68c9d3cf4dbbc096ded505bcf9ca24d43812c1
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dtolnay/cargo-expand/compare/1.0.53...1.0.55

Changelog: https://github.com/dtolnay/cargo-expand/releases/tag/1.0.55
---
 pkgs/development/tools/rust/cargo-expand/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-expand/default.nix b/pkgs/development/tools/rust/cargo-expand/default.nix
index f40390b92135..c43bbf941e57 100644
--- a/pkgs/development/tools/rust/cargo-expand/default.nix
+++ b/pkgs/development/tools/rust/cargo-expand/default.nix
@@ -5,16 +5,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-expand";
-  version = "1.0.53";
+  version = "1.0.55";
 
   src = fetchFromGitHub {
     owner = "dtolnay";
     repo = pname;
     rev = version;
-    sha256 = "sha256-+2ZZKX7w9P+2D6g1BYXC5tl4soYYKuDdAqIlJuD+OFE=";
+    sha256 = "sha256-qfOAo/LFW9DKL42T2YKISNXLykNxOIBvOOHMqTwtJXA=";
   };
 
-  cargoHash = "sha256-Rn7M95BHR1IaNE58EfuXWdyxhoMskIN7HmKVKhToS8s=";
+  cargoHash = "sha256-ATUBSs4V1kgiN0S6KrnaLU0Bf+yVsSWpPYufzgJCHJE=";
 
   meta = with lib; {
     description = "A utility and Cargo subcommand designed to let people expand macros in their Rust source code";

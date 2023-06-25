From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-expand: 1.0.55 -> 1.0.56
Date: Sun, 25 Jun 2023 02:50:47 +0000
Message-ID: <239675.patch.26bbadc5e2c1@nixpkgs.nixlore.dev>
In-Reply-To: <239675@nixpkgs.nixlore.dev>
References: <239675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239675/commits/26bbadc5e2c1c1fcec37a0d119f9055d02700b48
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dtolnay/cargo-expand/compare/1.0.55...1.0.56

Changelog: https://github.com/dtolnay/cargo-expand/releases/tag/1.0.56
---
 pkgs/development/tools/rust/cargo-expand/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-expand/default.nix b/pkgs/development/tools/rust/cargo-expand/default.nix
index c43bbf941e57..ff018c69e1de 100644
--- a/pkgs/development/tools/rust/cargo-expand/default.nix
+++ b/pkgs/development/tools/rust/cargo-expand/default.nix
@@ -5,16 +5,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-expand";
-  version = "1.0.55";
+  version = "1.0.56";
 
   src = fetchFromGitHub {
     owner = "dtolnay";
     repo = pname;
     rev = version;
-    sha256 = "sha256-qfOAo/LFW9DKL42T2YKISNXLykNxOIBvOOHMqTwtJXA=";
+    sha256 = "sha256-7XOOdDewLzLNtPqq26XTAQ0apa6L1x0b7ruvxc4Pdhw=";
   };
 
-  cargoHash = "sha256-ATUBSs4V1kgiN0S6KrnaLU0Bf+yVsSWpPYufzgJCHJE=";
+  cargoHash = "sha256-imVIRZiuMMSdW/iLlYPS7Z/xQdfWegxR3LXbjvSjieM=";
 
   meta = with lib; {
     description = "A utility and Cargo subcommand designed to let people expand macros in their Rust source code";

From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-binstall: 1.29.0 -> 1.30.0
Date: Sun, 13 Dec 2026 00:21:00 +0000
Message-ID: <601610.patch.503341a920c7@nixpkgs.nixlore.dev>
In-Reply-To: <601610@nixpkgs.nixlore.dev>
References: <601610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601610/commits/503341a920c7ac545394d93799ce165a1c71c2fb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cargo-bins/cargo-binstall/compare/v1.29.0...v1.30.0

Changelog: https://github.com/cargo-bins/cargo-binstall/releases/tag/v1.30.0
(cherry picked from commit 30ac8f54c0b79a2fc3453486d89f72aeb9d05275)
---
 pkgs/by-name/ca/cargo-binstall/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-binstall/package.nix b/pkgs/by-name/ca/cargo-binstall/package.nix
index 9e819158d763..a35129748b36 100644
--- a/pkgs/by-name/ca/cargo-binstall/package.nix
+++ b/pkgs/by-name/ca/cargo-binstall/package.nix
@@ -14,16 +14,16 @@
 
 rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-binstall";
-  version = "1.29.0";
+  version = "1.30.0";
 
   src = fetchFromGitHub {
     owner = "cargo-bins";
     repo = "cargo-binstall";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FlEH6yMvoKyimBvl32bEYd8sBNywCg4ZXcUMZzNZKvU=";
+    hash = "sha256-QDBnXlW5NgxpNg722TVrhDTZ0pgsTpnZ/3QonKpLQSk=";
   };
 
-  cargoHash = "sha256-zzaj4wKL3Cw4hhGRM8ASK3KhItkLslPRJ7LMrNY3Naw=";
+  cargoHash = "sha256-S5WCLQwHlTCXEFE+tCgbibLgb6IyjrHzQa24eFWmO34=";
 
   nativeBuildInputs = [
     installShellFiles

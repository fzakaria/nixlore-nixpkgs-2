From: "Oliver Evans" <oliverevans96@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-analyzer: Update repo owner
Date: Sat, 07 May 2022 02:24:19 +0000
Message-ID: <171899.patch.4655bf1cf480@nixpkgs.nixlore.dev>
In-Reply-To: <171899@nixpkgs.nixlore.dev>
References: <171899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171899/commits/4655bf1cf480fcedff4a92cc474bd51e2a0a1d76
X-GitHub-Login: OliverEvans96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Project recently moved from github:rust-analyzer/rust-analyzer
to github:rust-lang/rust-analyzer.

See discussion in https://github.com/NixOS/nixpkgs/pull/171464.
---
 pkgs/development/tools/rust/rust-analyzer/default.nix | 2 +-
 pkgs/development/tools/rust/rust-analyzer/update.sh   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
index c3c283db9b6e..acacdcefb415 100644
--- a/pkgs/development/tools/rust/rust-analyzer/default.nix
+++ b/pkgs/development/tools/rust/rust-analyzer/default.nix
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage rec {
   cargoSha256 = "sha256-uZCUruIBTNTKYWYb8xQgJ6FsKlRi+Sh5n7m7aVk+hHQ=";
 
   src = fetchFromGitHub {
-    owner = "rust-analyzer";
+    owner = "rust-lang";
     repo = "rust-analyzer";
     rev = version;
     sha256 = "sha256-5kAbd/tTc9vkr27ar44hnpXdS0vQg0OLJUMlp0FBjqA=";
diff --git a/pkgs/development/tools/rust/rust-analyzer/update.sh b/pkgs/development/tools/rust/rust-analyzer/update.sh
index 000a728a2b25..36c3fd3941b9 100755
--- a/pkgs/development/tools/rust/rust-analyzer/update.sh
+++ b/pkgs/development/tools/rust/rust-analyzer/update.sh
@@ -3,7 +3,7 @@
 # shellcheck shell=bash
 set -euo pipefail
 cd "$(dirname "$0")"
-owner=rust-analyzer
+owner=rust-lang
 repo=rust-analyzer
 nixpkgs=../../../../..
 

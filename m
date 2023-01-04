From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ruff: 0.0.209 -> 0.0.210
Date: Wed, 04 Jan 2023 15:30:15 +0000
Message-ID: <209048.patch.7818f94c3137@nixpkgs.nixlore.dev>
In-Reply-To: <209048@nixpkgs.nixlore.dev>
References: <209048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209048/commits/7818f94c3137af43c36983de92bd80115415df91
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/charliermarsh/ruff/compare/v0.0.209...v0.0.210

Changelog: https://github.com/charliermarsh/ruff/releases/tag/v0.0.210
---
 pkgs/development/tools/ruff/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ruff/default.nix b/pkgs/development/tools/ruff/default.nix
index 8c38ec2833ca..ce218e44eae9 100644
--- a/pkgs/development/tools/ruff/default.nix
+++ b/pkgs/development/tools/ruff/default.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "ruff";
-  version = "0.0.209";
+  version = "0.0.210";
 
   src = fetchFromGitHub {
     owner = "charliermarsh";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-DYMGGA/GGE4Vue8G61gmDFspODVI81vTK9iOuIB8dDA=";
+    sha256 = "sha256-BksZztjKlRaJ4KWTVTW5R+Oay0gJTqmnKV5KSo7NBM8=";
   };
 
-  cargoSha256 = "sha256-Uvl/3VutaquorMMd8KQlqBc5DOdh23oLZSjGExTqUWE=";
+  cargoSha256 = "sha256-ZKC+yPCxX8oRFAj36oOwWyNbyFHEFoBd+ROBagNi1Rw=";
 
   buildInputs = lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.CoreServices

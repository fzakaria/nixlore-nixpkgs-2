From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ruff: 0.0.225 -> 0.0.226
Date: Wed, 18 Jan 2023 16:40:37 +0000
Message-ID: <211426.patch.753dca6267ad@nixpkgs.nixlore.dev>
In-Reply-To: <211426@nixpkgs.nixlore.dev>
References: <211426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211426/commits/753dca6267ada0b37eaeaf9601b88b39be2da8d4
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/charliermarsh/ruff/compare/v0.0.225...v0.0.226

Changelog: https://github.com/charliermarsh/ruff/releases/tag/v0.0.226
---
 pkgs/development/tools/ruff/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ruff/default.nix b/pkgs/development/tools/ruff/default.nix
index f7bd3c44b831..fcad6097d063 100644
--- a/pkgs/development/tools/ruff/default.nix
+++ b/pkgs/development/tools/ruff/default.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "ruff";
-  version = "0.0.225";
+  version = "0.0.226";
 
   src = fetchFromGitHub {
     owner = "charliermarsh";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-RHJF7OiPwEc3hAqpUVrX9yYidrW/Lxh9yaLc67WJSrQ=";
+    sha256 = "sha256-1JLzDkwcC1EnJfJ03h3NZT+NxKMzhmCsDY2ATjgqM8w=";
   };
 
-  cargoSha256 = "sha256-F9/rgfm+OykUKoGioErOvrXm+UJ/ZGOJ7wiJM5Opp1E=";
+  cargoSha256 = "sha256-JK89z52fMV3BC2UO90F2j5fV5Skp7yN0vtTf4YOHnVs=";
 
   buildInputs = lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.CoreServices

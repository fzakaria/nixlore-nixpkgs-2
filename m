From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ruff: 0.0.213 -> 0.0.214
Date: Sat, 07 Jan 2023 18:51:12 +0000
Message-ID: <209539.patch.e6a7aee23b05@nixpkgs.nixlore.dev>
In-Reply-To: <209539@nixpkgs.nixlore.dev>
References: <209539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209539/commits/e6a7aee23b05199f0b55e5b600881ceff57c2bcb
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/charliermarsh/ruff/compare/v0.0.213...v0.0.214

Changelog: https://github.com/charliermarsh/ruff/releases/tag/v0.0.214
---
 pkgs/development/tools/ruff/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ruff/default.nix b/pkgs/development/tools/ruff/default.nix
index 2b46cbd2803b..49bfcc3847a9 100644
--- a/pkgs/development/tools/ruff/default.nix
+++ b/pkgs/development/tools/ruff/default.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "ruff";
-  version = "0.0.213";
+  version = "0.0.214";
 
   src = fetchFromGitHub {
     owner = "charliermarsh";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-JKcEt4d0KO7sStat+QsgANNVGbDcf5SWTQoi0FUj3Bk=";
+    sha256 = "sha256-Kesixl8GXuvsSTqMVpzwnqPBGDOfpOed+sLItPtjpDM=";
   };
 
-  cargoSha256 = "sha256-kQ7fxXnt9zYuApAPQwyZoCrv5Bq3MvKQ0hCaAQnJDx0=";
+  cargoSha256 = "sha256-cEvdOiu6dL8zcGTTSM0DzCU76b/lRAlzut08ExO7cz0=";
 
   buildInputs = lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.CoreServices

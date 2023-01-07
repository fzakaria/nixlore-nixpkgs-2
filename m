From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ruff: 0.0.214 -> 0.0.215
Date: Sat, 07 Jan 2023 18:51:13 +0000
Message-ID: <209539.patch.1fed657ff841@nixpkgs.nixlore.dev>
In-Reply-To: <209539@nixpkgs.nixlore.dev>
References: <209539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209539/commits/1fed657ff841c622f702a830cebdfda93cd1b003
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/charliermarsh/ruff/compare/v0.0.214...v0.0.215

Changelog: https://github.com/charliermarsh/ruff/releases/tag/v0.0.215
---
 pkgs/development/tools/ruff/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ruff/default.nix b/pkgs/development/tools/ruff/default.nix
index 49bfcc3847a9..5246f13e564d 100644
--- a/pkgs/development/tools/ruff/default.nix
+++ b/pkgs/development/tools/ruff/default.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "ruff";
-  version = "0.0.214";
+  version = "0.0.215";
 
   src = fetchFromGitHub {
     owner = "charliermarsh";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-Kesixl8GXuvsSTqMVpzwnqPBGDOfpOed+sLItPtjpDM=";
+    sha256 = "sha256-f/ZqHPZ1lhYn1iPz0dwIQQpjWmZj1fxBiVMTbT8bTRo=";
   };
 
-  cargoSha256 = "sha256-cEvdOiu6dL8zcGTTSM0DzCU76b/lRAlzut08ExO7cz0=";
+  cargoSha256 = "sha256-o3W0yyqGh3CDgymISsJyxLolxwOAY4p8ldrCwU8qwiA=";
 
   buildInputs = lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.CoreServices

From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ruff: 0.0.201 -> 0.0.203
Date: Fri, 30 Dec 2022 20:51:46 +0000
Message-ID: <208405.patch.412d4ebdc427@nixpkgs.nixlore.dev>
In-Reply-To: <208405@nixpkgs.nixlore.dev>
References: <208405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208405/commits/412d4ebdc427862cea812b7c0330cb50b74864a2
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/charliermarsh/ruff/compare/v0.0.201...v0.0.203

Changelog: https://github.com/charliermarsh/ruff/releases/tag/v0.0.203
---
 pkgs/development/tools/ruff/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ruff/default.nix b/pkgs/development/tools/ruff/default.nix
index bf7ea832eabc..43a38ec311a9 100644
--- a/pkgs/development/tools/ruff/default.nix
+++ b/pkgs/development/tools/ruff/default.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "ruff";
-  version = "0.0.201";
+  version = "0.0.203";
 
   src = fetchFromGitHub {
     owner = "charliermarsh";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-+Jt7uvwzA1AtSaQOqsZBm9k0OBSvOaAoNBpsiZ/G+wI=";
+    sha256 = "sha256-phR43uqyAlFVldaUKGmBZ44PDbMGutJwGUKJk94kyp8=";
   };
 
-  cargoSha256 = "sha256-8wxS1ViA5F+y8gkKfSENYga/YSZ7QE8cl2lQlVL382Y=";
+  cargoSha256 = "sha256-fqhKVRrd/xGaaKujXobY60loHCSUQgHFwcvLrXM4/U0=";
 
   buildInputs = lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.CoreServices

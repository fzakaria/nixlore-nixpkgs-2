From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ruff: 0.0.204 -> 0.0.205
Date: Fri, 30 Dec 2022 20:51:48 +0000
Message-ID: <208405.patch.ddcaff2da59c@nixpkgs.nixlore.dev>
In-Reply-To: <208405@nixpkgs.nixlore.dev>
References: <208405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208405/commits/ddcaff2da59cf9a1d2a55084af0e4bc05f1c8392
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/charliermarsh/ruff/compare/v0.0.204...v0.0.205

Changelog: https://github.com/charliermarsh/ruff/releases/tag/v0.0.205
---
 pkgs/development/tools/ruff/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ruff/default.nix b/pkgs/development/tools/ruff/default.nix
index 810eb22330f0..5caa5357e9b7 100644
--- a/pkgs/development/tools/ruff/default.nix
+++ b/pkgs/development/tools/ruff/default.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "ruff";
-  version = "0.0.204";
+  version = "0.0.205";
 
   src = fetchFromGitHub {
     owner = "charliermarsh";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-xKei/U5aDiwTMRtcg9i1p0dRTMcZ7DMK4BQImJw0PbE=";
+    sha256 = "sha256-fs9AjYnsOV3tbmoXoIfK5OJbErfImQl01TvorS/R4zc=";
   };
 
-  cargoSha256 = "sha256-d5vwHj2yJH7w0/5I0VpXpaY6+DsGgEnZkoKhiDegobE=";
+  cargoSha256 = "sha256-YirtNOamGgjM84rZcZhOXfWj1WD4vvAJvi6nKx0lmTI=";
 
   buildInputs = lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.CoreServices

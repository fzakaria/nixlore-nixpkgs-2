From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ruff: 0.0.203 -> 0.0.204
Date: Fri, 30 Dec 2022 20:51:47 +0000
Message-ID: <208405.patch.56c5f3ceeca7@nixpkgs.nixlore.dev>
In-Reply-To: <208405@nixpkgs.nixlore.dev>
References: <208405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208405/commits/56c5f3ceeca796382de879dbebc686cbf818c561
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/charliermarsh/ruff/compare/v0.0.203...v0.0.204

Changelog: https://github.com/charliermarsh/ruff/releases/tag/v0.0.204
---
 pkgs/development/tools/ruff/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ruff/default.nix b/pkgs/development/tools/ruff/default.nix
index 43a38ec311a9..810eb22330f0 100644
--- a/pkgs/development/tools/ruff/default.nix
+++ b/pkgs/development/tools/ruff/default.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "ruff";
-  version = "0.0.203";
+  version = "0.0.204";
 
   src = fetchFromGitHub {
     owner = "charliermarsh";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-phR43uqyAlFVldaUKGmBZ44PDbMGutJwGUKJk94kyp8=";
+    sha256 = "sha256-xKei/U5aDiwTMRtcg9i1p0dRTMcZ7DMK4BQImJw0PbE=";
   };
 
-  cargoSha256 = "sha256-fqhKVRrd/xGaaKujXobY60loHCSUQgHFwcvLrXM4/U0=";
+  cargoSha256 = "sha256-d5vwHj2yJH7w0/5I0VpXpaY6+DsGgEnZkoKhiDegobE=";
 
   buildInputs = lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.CoreServices

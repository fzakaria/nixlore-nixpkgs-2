From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ruff: 0.0.190 -> 0.0.191
Date: Wed, 21 Dec 2022 21:20:26 +0000
Message-ID: <207147.patch.41eb29239a98@nixpkgs.nixlore.dev>
In-Reply-To: <207147@nixpkgs.nixlore.dev>
References: <207147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207147/commits/41eb29239a98a088aecba339ad4e83b39ad47094
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/charliermarsh/ruff/compare/v0.0.190...v0.0.191

Changelog: https://github.com/charliermarsh/ruff/releases/tag/v0.0.191
---
 pkgs/development/tools/ruff/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ruff/default.nix b/pkgs/development/tools/ruff/default.nix
index 39005dcdb645..baebbee0aff7 100644
--- a/pkgs/development/tools/ruff/default.nix
+++ b/pkgs/development/tools/ruff/default.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "ruff";
-  version = "0.0.190";
+  version = "0.0.191";
 
   src = fetchFromGitHub {
     owner = "charliermarsh";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-6Jr++1lPoaMWA7Ocu9VXSBbHweJP4nE9ZJPX+TOiK0o=";
+    sha256 = "sha256-tjiXVxUXZvWzEDp/HjzOmMP159nLqGMCxejKITckZXQ=";
   };
 
-  cargoSha256 = "sha256-BnDkRWRZM/T+OpOomQCtPXQpL76jSrbaD1W7WxTSbTw=";
+  cargoSha256 = "sha256-fCcXi1ebMiNrvyqE7dS5euUgNWQ8NkywxzDkJ29kTcI=";
 
   buildInputs = lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.CoreServices

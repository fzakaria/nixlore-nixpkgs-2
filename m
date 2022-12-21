From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ruff: 0.0.189 -> 0.0.190
Date: Wed, 21 Dec 2022 21:20:25 +0000
Message-ID: <207147.patch.f39a5a1fc8b2@nixpkgs.nixlore.dev>
In-Reply-To: <207147@nixpkgs.nixlore.dev>
References: <207147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207147/commits/f39a5a1fc8b287b3ca77b471fe234ed898bc81c8
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/charliermarsh/ruff/compare/v0.0.189...v0.0.190

Changelog: https://github.com/charliermarsh/ruff/releases/tag/v0.0.190
---
 pkgs/development/tools/ruff/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ruff/default.nix b/pkgs/development/tools/ruff/default.nix
index 4930b87e9458..39005dcdb645 100644
--- a/pkgs/development/tools/ruff/default.nix
+++ b/pkgs/development/tools/ruff/default.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "ruff";
-  version = "0.0.189";
+  version = "0.0.190";
 
   src = fetchFromGitHub {
     owner = "charliermarsh";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-KyYQD9Ieg15ZT5JN4EGRusYqBkANw23ao2Of7A9tFE0=";
+    sha256 = "sha256-6Jr++1lPoaMWA7Ocu9VXSBbHweJP4nE9ZJPX+TOiK0o=";
   };
 
-  cargoSha256 = "sha256-v++DabAqhcvVhKnbVtsiX8empbkDp7oTfUdYTNLpYO8=";
+  cargoSha256 = "sha256-BnDkRWRZM/T+OpOomQCtPXQpL76jSrbaD1W7WxTSbTw=";
 
   buildInputs = lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.CoreServices

From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ruff: 0.0.210 -> 0.0.211
Date: Wed, 04 Jan 2023 15:30:16 +0000
Message-ID: <209048.patch.7ef0a612f2c4@nixpkgs.nixlore.dev>
In-Reply-To: <209048@nixpkgs.nixlore.dev>
References: <209048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209048/commits/7ef0a612f2c417078ff1c8e8bdb7ef4aca729626
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/charliermarsh/ruff/compare/v0.0.210...v0.0.211

Changelog: https://github.com/charliermarsh/ruff/releases/tag/v0.0.211
---
 pkgs/development/tools/ruff/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ruff/default.nix b/pkgs/development/tools/ruff/default.nix
index ce218e44eae9..f5ed76b2b0da 100644
--- a/pkgs/development/tools/ruff/default.nix
+++ b/pkgs/development/tools/ruff/default.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "ruff";
-  version = "0.0.210";
+  version = "0.0.211";
 
   src = fetchFromGitHub {
     owner = "charliermarsh";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-BksZztjKlRaJ4KWTVTW5R+Oay0gJTqmnKV5KSo7NBM8=";
+    sha256 = "sha256-rU/+IZCSkMdDlfWgEZJIS6/55n8id2UAF/kK2NpXDaQ=";
   };
 
-  cargoSha256 = "sha256-ZKC+yPCxX8oRFAj36oOwWyNbyFHEFoBd+ROBagNi1Rw=";
+  cargoSha256 = "sha256-OnolQKFqHRQmWy152SSIK9NuDh12tHxXfo6/2essPmc=";
 
   buildInputs = lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.CoreServices

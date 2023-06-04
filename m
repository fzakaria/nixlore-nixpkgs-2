From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyperfine: 0.17.0 -> 1.17.0
Date: Sun, 04 Jun 2023 13:43:54 +0000
Message-ID: <235934.patch.6672ae61c1e0@nixpkgs.nixlore.dev>
In-Reply-To: <235934@nixpkgs.nixlore.dev>
References: <235934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235934/commits/6672ae61c1e054c679e9659f7cead4b56fa60b42
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sharkdp/hyperfine/compare/v0.17.0...v1.17.0

Changelog: https://github.com/sharkdp/hyperfine/blob/v1.17.0/CHANGELOG.md
---
 pkgs/tools/misc/hyperfine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/hyperfine/default.nix b/pkgs/tools/misc/hyperfine/default.nix
index 2acff9bb5ebd..e37033839c83 100644
--- a/pkgs/tools/misc/hyperfine/default.nix
+++ b/pkgs/tools/misc/hyperfine/default.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "hyperfine";
-  version = "0.17.0";
+  version = "1.17.0";
 
   src = fetchFromGitHub {
     owner = "sharkdp";
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-IUjOklkEiy/U2HjjMt1X1uSpIkTAYOPiPQ+70xvvxKA=";
   };
 
-  cargoHash = "sha256-cm6opZrdSEY4qsYQzgCJ8wx6iIIuytySWh3F3Roo/JQ=";
+  cargoHash = "sha256-VjkcQueBODEADHdWOts2f3Zjar43hi0UXzVhvkK4o8I=";
 
   nativeBuildInputs = [ installShellFiles ];
   buildInputs = lib.optional stdenv.isDarwin Security;

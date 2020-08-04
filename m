From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/tools/package-management/wapm/cli/default.nix
Date: Tue, 04 Aug 2020 19:04:26 +0000
Message-ID: <94675.patch.b9f9a5e0f6e8@nixpkgs.nixlore.dev>
In-Reply-To: <94675@nixpkgs.nixlore.dev>
References: <94675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94675/commits/b9f9a5e0f6e8ac42798de90f31cd1b89b28d8b14
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/package-management/wapm/cli/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/package-management/wapm/cli/default.nix b/pkgs/tools/package-management/wapm/cli/default.nix
index 7bb5fefa9883..187a41ebd9ee 100644
--- a/pkgs/tools/package-management/wapm/cli/default.nix
+++ b/pkgs/tools/package-management/wapm/cli/default.nix
@@ -8,7 +8,6 @@
 rustPlatform.buildRustPackage rec {
   pname = "wapm-cli";
   version = "0.5.0";
-  cargoSha256 = "1bx9rv6bkmkpysz0zfcwfv88r47d5nbzw0zwakqs3n7mdsyb4q2x";
 
   src = fetchFromGitHub {
     owner = "wasmerio";

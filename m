From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Thu, 28 Jul 2022 20:37:04 +0000
Message-ID: <183477.patch.04bea1ac45da@nixpkgs.nixlore.dev>
In-Reply-To: <183477@nixpkgs.nixlore.dev>
References: <183477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183477/commits/04bea1ac45da7d2e52d2b3063ba8a7de3bb3ef83
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/wapm/cli/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/wapm/cli/default.nix b/pkgs/tools/package-management/wapm/cli/default.nix
index 54d75cf5d4ff..b71bb166ea8b 100644
--- a/pkgs/tools/package-management/wapm/cli/default.nix
+++ b/pkgs/tools/package-management/wapm/cli/default.nix
@@ -1,12 +1,12 @@
-{ darwin
+{ lib
 , fetchFromGitHub
-, lib
 , libiconv
 , openssl
 , rustPlatform
 , Security
 , stdenv
-, SystemConfiguration }:
+, SystemConfiguration
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "wapm-cli";

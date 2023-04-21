From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] dev86: change self to finalAttrs
Date: Fri, 21 Apr 2023 15:57:34 +0000
Message-ID: <227459.patch.aa5357d1a5c1@nixpkgs.nixlore.dev>
In-Reply-To: <227459@nixpkgs.nixlore.dev>
References: <227459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227459/commits/aa5357d1a5c1277ec3085951b30e4ba0b63f3c52
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dev86/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/dev86/default.nix b/pkgs/development/compilers/dev86/default.nix
index 67448f38f257..c42c4ce88c15 100644
--- a/pkgs/development/compilers/dev86/default.nix
+++ b/pkgs/development/compilers/dev86/default.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 }:
 
-stdenv.mkDerivation (self: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dev86";
   version = "unstable-2022-07-19";
 

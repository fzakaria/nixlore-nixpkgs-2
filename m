From: "Endercheif" <reet22singh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Backport version bump to 0.30.5 for gleam
Date: Thu, 17 Aug 2023 04:49:32 +0000
Message-ID: <249677.patch.744d79d90591@nixpkgs.nixlore.dev>
In-Reply-To: <249677@nixpkgs.nixlore.dev>
References: <249677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249677/commits/744d79d905911cc3c3a9c93a4357f84bb9fd67dc
X-GitHub-Login: Enderchief
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gleam/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/gleam/default.nix b/pkgs/development/compilers/gleam/default.nix
index 706a4f254328..eacd38ae7bd6 100644
--- a/pkgs/development/compilers/gleam/default.nix
+++ b/pkgs/development/compilers/gleam/default.nix
@@ -31,8 +31,6 @@ rustPlatform.buildRustPackage rec {
 
   passthru.updateScript = nix-update-script { };
 
-  passthru.updateScript = nix-update-script { };
-
   meta = with lib; {
     description = "A statically typed language for the Erlang VM";
     homepage = "https://gleam.run/";

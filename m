From: "Sergei Lukianov" <me@slukjanov.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mdbook-admonish: remove unused fetchpatch from inputs
Date: Thu, 08 Dec 2022 08:02:16 +0000
Message-ID: <205113.patch.955bbec005a9@nixpkgs.nixlore.dev>
In-Reply-To: <205113@nixpkgs.nixlore.dev>
References: <205113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205113/commits/955bbec005a9a405bca543e40fdb321998d3ad59
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/mdbook-admonish/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/mdbook-admonish/default.nix b/pkgs/tools/text/mdbook-admonish/default.nix
index 80d9152af426..c2f45425076f 100644
--- a/pkgs/tools/text/mdbook-admonish/default.nix
+++ b/pkgs/tools/text/mdbook-admonish/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, rustPlatform, CoreServices }:
+{ lib, stdenv, fetchFromGitHub, rustPlatform, CoreServices }:
 
 rustPlatform.buildRustPackage rec {
   pname = "mdbook-admonish";

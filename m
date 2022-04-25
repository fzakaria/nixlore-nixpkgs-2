From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Mon, 25 Apr 2022 21:37:28 +0000
Message-ID: <170330.patch.68bc787f2df4@nixpkgs.nixlore.dev>
In-Reply-To: <170330@nixpkgs.nixlore.dev>
References: <170330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170330/commits/68bc787f2df4634298eebed8932571f4b18cb738
X-GitHub-Login: mothsART
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/pouf/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/pouf/default.nix b/pkgs/tools/misc/pouf/default.nix
index 4bc403afa6d8..9a6520453938 100644
--- a/pkgs/tools/misc/pouf/default.nix
+++ b/pkgs/tools/misc/pouf/default.nix
@@ -1,7 +1,7 @@
-{ lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform
+{ lib
+, stdenv
+, fetchFromGitHub
+, rustPlatform
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage rec {
     sha256 = "0q7kj6x61xci8piax6vg3bsm9di11li7pm84vj13iwahdydhs1hn";
   };
 
-  cargoSha256 = "sha256:128fgdp74lyv5k054cdjxzwmyb5cyy0jq0a9l4bsc34122mznnq7";
+  cargoSha256 = "128fgdp74lyv5k054cdjxzwmyb5cyy0jq0a9l4bsc34122mznnq7";
 
   meta = with lib; {
     description = "A cli program for produce fake datas.";

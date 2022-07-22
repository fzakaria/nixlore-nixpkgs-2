From: "Dov Alperin" <git@dov.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bun: 0.1.2 -> 0.1.4
Date: Fri, 22 Jul 2022 16:40:50 +0000
Message-ID: <182488.patch.8edd7c1dd93b@nixpkgs.nixlore.dev>
In-Reply-To: <182488@nixpkgs.nixlore.dev>
References: <182488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182488/commits/8edd7c1dd93b594521ca583b254f8f28aa595854
X-GitHub-Login: DAlperin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/bun/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
index dcfad88bdcbe..27758272fd90 100644
--- a/pkgs/development/web/bun/default.nix
+++ b/pkgs/development/web/bun/default.nix
@@ -4,25 +4,25 @@ let
     aarch64-darwin = {
       arch = "aarch64";
       shortName = "darwin";
-      sha256 = "sha256-6mi1I8dga16dQLFy2+qa4dzDzlW6J0fdiv104Re3cZ0=";
+      sha256 = "1gfqd13nvzaw74czgn8zn3igg9ya89ddmwj3qslzgc71i3zv66sq";
     };
 
     x86_64-darwin = {
       arch = "x64";
       shortName = "darwin";
-      sha256 = "sha256-RGlpwRKLo4Y6uPvwubclIg3wJWePgKTDJvuzdxOrtfM=";
+      sha256 = "0pxcy1g83rdqpkips2s0j8vynd7y7bw78bq9qdhx8dkvxa1sj2br";
     };
 
     x86_64-linux = {
       arch = "x64";
       shortName = "linux";
-      sha256 = "sha256-Xjm+1wkAsC5Mn6Fm4MRdGyL4gpw2L++N0nKo7ofXLXs=";
+      sha256 = "1rmy5xy5sf5gqgggg1fyxyhywlf1nw745fhblvxy0xdqd6zis3xq";
     };
   };
   dist = dists.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
 in
 stdenvNoCC.mkDerivation rec {
-  version = "0.1.2";
+  version = "0.1.4";
   pname = "bun";
 
   src = fetchurl {

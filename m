From: "Jakob Leifhelm" <jakob.leifhelm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfonts: 1.1.0 -> 1.1.2
Date: Tue, 29 Aug 2023 07:41:12 +0000
Message-ID: <252093.patch.68a49bb64130@nixpkgs.nixlore.dev>
In-Reply-To: <252093@nixpkgs.nixlore.dev>
References: <252093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252093/commits/68a49bb641302afb4b91dd2ef6660129d43220fa
X-GitHub-Login: leifhelm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cfonts/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/cfonts/default.nix b/pkgs/tools/misc/cfonts/default.nix
index a4faf4866585e..cbee66e68f4a6 100644
--- a/pkgs/tools/misc/cfonts/default.nix
+++ b/pkgs/tools/misc/cfonts/default.nix
@@ -1,17 +1,14 @@
-{ lib
-, rustPlatform
-, fetchCrate
-}:
+{ lib, rustPlatform, fetchCrate }:
 rustPlatform.buildRustPackage rec {
   pname = "cfonts";
-  version = "1.1.0";
+  version = "1.1.2";
 
   src = fetchCrate {
     inherit pname version;
-    sha256 = "sha256-STeLEHgggshhyLCfqiJmDcmwxqQ1AOGHj2ATliEY+DA=";
+    hash = "sha256-bnjrbcQ2MMZsM0rWWk+xkA58rSREHWfSvlGDAHKIPAw=";
   };
 
-  cargoHash = "sha256-GGi4OduO9FPIWllxlx4tK3lix36zF0FNDyptzftV0GY=";
+  cargoHash = "sha256-8NgEsFglt+JyP5D61mT4Z8SIbPATJskiEpn8tWy+yjk=";
 
   meta = with lib; {
     homepage = "https://github.com/dominikwilkowski/cfonts";

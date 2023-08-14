From: "lunik1" <ch.gpg@themaw.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iosevka: 26.0.2 -> 26.1.0
Date: Mon, 14 Aug 2023 22:11:30 +0000
Message-ID: <249209.patch.033b37c64249@nixpkgs.nixlore.dev>
In-Reply-To: <249209@nixpkgs.nixlore.dev>
References: <249209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249209/commits/033b37c6424925bc8880d7ac8d6a6dd4d897eda7
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/be5invis/iosevka/compare/v26.0.2...v26.1.0
---
 pkgs/data/fonts/iosevka/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
index 28c403335d26..53adb25bd4e2 100644
--- a/pkgs/data/fonts/iosevka/default.nix
+++ b/pkgs/data/fonts/iosevka/default.nix
@@ -55,16 +55,16 @@ assert (extraParameters != null) -> set != null;
 
 buildNpmPackage rec {
   pname = if set != null then "iosevka-${set}" else "iosevka";
-  version = "26.0.2";
+  version = "26.1.0";
 
   src = fetchFromGitHub {
     owner = "be5invis";
     repo = "iosevka";
     rev = "v${version}";
-    hash = "sha256-thQrjK+5Um0T1GK/VZpZoioWvW/ncoHUGEb19/hUIHc=";
+    hash = "sha256-oiDAX0y5LceWNTOYU9URfjIKxA0jidiZVpVDQdwAQNQ=";
   };
 
-  npmDepsHash = "sha256-28ZyVY6/MkeFWBXmQMY+vLsfDsEvGyY9s6eYW5OzYvw=";
+  npmDepsHash = "sha256-+r5vIObmXbOlwHY8FlQ2ozf/zmf5q0naj384mgJhNsk=";
 
   nativeBuildInputs = [
     remarshal

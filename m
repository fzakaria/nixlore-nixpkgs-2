From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trusttunnel-endpoint: 1.1.0 -> 1.3.1
Date: Mon, 14 Dec 2026 00:25:20 +0000
Message-ID: <602132.patch.35b8fc028022@nixpkgs.nixlore.dev>
In-Reply-To: <602132@nixpkgs.nixlore.dev>
References: <602132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602132/commits/35b8fc028022d17c26fad319feb16f777ada6658
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trusttunnel-endpoint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trusttunnel-endpoint/package.nix b/pkgs/by-name/tr/trusttunnel-endpoint/package.nix
index 45a5fc86c446..b6de0c4a99ab 100644
--- a/pkgs/by-name/tr/trusttunnel-endpoint/package.nix
+++ b/pkgs/by-name/tr/trusttunnel-endpoint/package.nix
@@ -12,14 +12,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "trusttunnel-endpoint";
-  version = "1.1.0";
+  version = "1.3.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "TrustTunnel";
     repo = "TrustTunnel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4cItVXJNGSFihHXWMpLKx/qJABwLZCvlJYGw2nM9SHY=";
+    hash = "sha256-wn/ikm8ZlycFPvzToimJVW0t0AJMKurFKVtg9xoDIuA=";
   };
 
   cargoPatches = [
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./boring-v5.patch
   ];
 
-  cargoHash = "sha256-wZbyro1ozP+h/o8MocgI8FxeJHfEzessWfNObfc4CEg=";
+  cargoHash = "sha256-rCyyosimvIMiyp7IBligjURUTiW0nzoOWFesV+HmMEE=";
 
   postPatch = ''
     substituteInPlace $cargoDepsCopy/*/boring-sys-*/build/main.rs $cargoDepsCopy/*/quiche-*/src/build.rs \

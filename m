From: "elkowar" <5300871+elkowar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipr: 0.0.12 -> 0.0.15
Date: Thu, 01 Oct 2020 18:05:15 +0000
Message-ID: <99313.patch.ea329b5547be@nixpkgs.nixlore.dev>
In-Reply-To: <99313@nixpkgs.nixlore.dev>
References: <99313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99313/commits/ea329b5547be055fd42bfcc03f378ce3cb5b3732
X-GitHub-Login: elkowar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pipr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/pipr/default.nix b/pkgs/applications/misc/pipr/default.nix
index b5a12f9ce7ee..b3bde2a1c241 100644
--- a/pkgs/applications/misc/pipr/default.nix
+++ b/pkgs/applications/misc/pipr/default.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "pipr";
-  version = "0.0.12";
+  version = "0.0.15";
 
   src = fetchFromGitHub {
     owner = "ElKowar";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0l7yvpc59mbzh87lngj6pj8w586fwa07829l5x9mmxnkf6srapmc";
+    sha256 = "1pbj198nqi27kavz9bm31a3h7h70by6l00046x09yf9n8qjpp01w";
   };
 
-  cargoSha256 = "1xzc1x5mjvj2jgdhwmjbdbqi8d7ln1ss7akn72d96kmy1wsj1qsa";
+  cargoSha256 = "1dcrafpf252dpjvimaibb93082nymb26wwbvr34zd6j7z285vach";
 
   nativeBuildInputs = [ makeWrapper ];
   postFixup = ''

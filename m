From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librespot: 0.3.1 -> 0.4.1
Date: Thu, 28 Jul 2022 21:58:12 +0000
Message-ID: <183496.patch.728d88ac3db8@nixpkgs.nixlore.dev>
In-Reply-To: <183496@nixpkgs.nixlore.dev>
References: <183496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183496/commits/728d88ac3db8992a0f8af4823d7486580204ad56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/librespot/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/librespot/default.nix b/pkgs/applications/audio/librespot/default.nix
index 8772171c8ce2..7db743750714 100644
--- a/pkgs/applications/audio/librespot/default.nix
+++ b/pkgs/applications/audio/librespot/default.nix
@@ -4,16 +4,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "librespot";
-  version = "0.3.1";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "librespot-org";
     repo = "librespot";
     rev = "v${version}";
-    sha256 = "1fv2sk89rf1vraq823bxddlxj6b4gqhfpc36xr7ibz2405zickfv";
+    sha256 = "sha256-l4SQQL4LC3DXVq0fsJ6u1t03psK8xNPfd2DK7i5HHOU=";
   };
 
-  cargoSha256 = "1sal85gsbnrabxi39298w9njdc08csnwl40akd6k9fsc0fmpn1b0";
+  cargoSha256 = "sha256-93W5WYZ8rxntqMrsDgMDQzZusU9HM4aHgEfN7Dg7cY8=";
 
   nativeBuildInputs = [ pkg-config ];
 

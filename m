From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/61] wav2letter_0_2 update to unstable
Date: Mon, 30 Jan 2023 10:02:17 +0000
Message-ID: <213532.patch.cd5c0e5acbf4@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/cd5c0e5acbf40bf4abb4c255ebe99702ce0e7799
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/accessibility/talon/wav2letter_0_2.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/accessibility/talon/wav2letter_0_2.nix b/pkgs/applications/accessibility/talon/wav2letter_0_2.nix
index 6ecc470ecad4..015e3eac267c 100644
--- a/pkgs/applications/accessibility/talon/wav2letter_0_2.nix
+++ b/pkgs/applications/accessibility/talon/wav2letter_0_2.nix
@@ -22,15 +22,15 @@ if (flashlight_FOUND)
 
 stdenv.mkDerivation rec {
   pname = "wav2letter";
-  version = "0.2";
+  version = "0.2-unstable-2022-12-03";
 
   src = fetchFromGitHub {
     owner = "flashlight";
     repo = "wav2letter";
     # this breaks because of a bug in fetchurl https://github.com/NixOS/nixpkgs/issues/213560
     #rev = "v${version}";
-    rev = "b1d1f89f586120a978a4666cffd45c55f0a2e564";
-    sha256 = "sha256-0WH6um0w4uz3lMyvMuS1v2g7hUGcsXq2fbfB6oDlFbQ=";
+    rev = "93bffaef9caa9c8711ff383c1fce338e5cb5a506";
+    sha256 = "sha256-FRWGBRKvhPr59An1L/H5gQjhYLn6b5iiTMuBMW2TLUI=";
   };
 
   nativeBuildInputs = [

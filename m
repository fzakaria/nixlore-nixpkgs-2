From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/61] wav2letter_0_2 fix
Date: Mon, 30 Jan 2023 10:01:53 +0000
Message-ID: <213532.patch.1cd179a8b783@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/1cd179a8b783f9f0c69cfb975b87aa20e8a9ee24
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/accessibility/talon/wav2letter_0_2.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/accessibility/talon/wav2letter_0_2.nix b/pkgs/applications/accessibility/talon/wav2letter_0_2.nix
index b9c6d71c7ee4..e1130fcff2d8 100644
--- a/pkgs/applications/accessibility/talon/wav2letter_0_2.nix
+++ b/pkgs/applications/accessibility/talon/wav2letter_0_2.nix
@@ -4,6 +4,7 @@
 , cmake
 , arrayfire
 , glog
+, flashlight
 }:
 
 stdenv.mkDerivation rec {
@@ -26,6 +27,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     arrayfire
     glog
+    flashlight # TODO? use old version for wav2letter 0.2
   ];
 
   meta = {

From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/61] fftw: cmake, remove output man
Date: Mon, 30 Jan 2023 10:02:31 +0000
Message-ID: <213532.patch.04f870fc79b5@nixpkgs.nixlore.dev>
In-Reply-To: <213532@nixpkgs.nixlore.dev>
References: <213532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213532/commits/04f870fc79b5467b064732d76cdd56a5a4f2d315
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fftw/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/fftw/default.nix b/pkgs/development/libraries/fftw/default.nix
index 4508cf0816e9..7fb6ff2abf4d 100644
--- a/pkgs/development/libraries/fftw/default.nix
+++ b/pkgs/development/libraries/fftw/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-VskyVJhSzdz6/as4ILAgDHdCZ1vpIXnlnmIVs0DiZGc=";
   };
 
-  outputs = [ "out" "dev" "man" ];
+  outputs = [ "out" "dev" ];
   outputBin = "dev"; # fftw-wisdom
 
   nativeBuildInputs = [

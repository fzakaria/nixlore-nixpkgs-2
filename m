From: "Christian Albertsen" <christian@wudika.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix missing link to QT libraries
Date: Wed, 02 Dec 2020 07:24:59 +0000
Message-ID: <105663.patch.4a0337f20640@nixpkgs.nixlore.dev>
In-Reply-To: <105663@nixpkgs.nixlore.dev>
References: <105663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105663/commits/4a0337f20640dc9bfca48940445102ba068a94c1
X-GitHub-Login: mannahusum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/pianobooster/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/pianobooster/default.nix b/pkgs/applications/audio/pianobooster/default.nix
index 4832fce1e962..128ac910ba09 100644
--- a/pkgs/applications/audio/pianobooster/default.nix
+++ b/pkgs/applications/audio/pianobooster/default.nix
@@ -1,8 +1,9 @@
 { stdenv, fetchFromGitHub, cmake, pkg-config, qttools
-, alsaLib, ftgl, libGLU, libjack2, qtbase, rtmidi
+, alsaLib, ftgl, libGLU, libjack2, qtbase, rtmidi,
+mkDerivation
 }:
 
-stdenv.mkDerivation rec {
+mkDerivation rec {
   pname = "pianobooster";
   version = "0.7.2b";
 

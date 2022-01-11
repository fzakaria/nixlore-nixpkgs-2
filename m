From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! plasma-applet-commandoutput: init at 2022-01-11
Date: Tue, 11 Jan 2022 09:08:29 +0000
Message-ID: <154485.patch.ebd6544b3eab@nixpkgs.nixlore.dev>
In-Reply-To: <154485@nixpkgs.nixlore.dev>
References: <154485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154485/commits/ebd6544b3eab6ec1f44cdca38a8612d2e4ef5fd2
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/plasma-applet-commandoutput/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/plasma-applet-commandoutput/default.nix b/pkgs/applications/misc/plasma-applet-commandoutput/default.nix
index 2485a0d114bd..196efc893a1c 100644
--- a/pkgs/applications/misc/plasma-applet-commandoutput/default.nix
+++ b/pkgs/applications/misc/plasma-applet-commandoutput/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, cmake, extra-cmake-modules, plasma-framework, kwindowsystem, plasma-pa, fetchFromGitHub }:
+{ lib, stdenv, cmake, extra-cmake-modules, plasma-framework, kwindowsystem, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
   pname = "plasma-applet-commandoutput";
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   patches = [ ./cmake.patch ];
   postPatch = "rm build";
   nativeBuildInputs = [ cmake extra-cmake-modules ];
-  buildInputs = [ plasma-framework kwindowsystem plasma-pa ];
+  buildInputs = [ plasma-framework kwindowsystem ];
 
   dontWrapQtApps = true;
 

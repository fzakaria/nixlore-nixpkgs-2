From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] pyotherside: use qtquickcontrols2
Date: Mon, 19 Oct 2020 04:57:24 +0000
Message-ID: <101050.patch.b87d7909b4ee@nixpkgs.nixlore.dev>
In-Reply-To: <101050@nixpkgs.nixlore.dev>
References: <101050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101050/commits/b87d7909b4ee7ba8f836e47c6f0f1d4b685a8514
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pyotherside/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pyotherside/default.nix b/pkgs/development/libraries/pyotherside/default.nix
index 047142c8a5df..3d437756eb7f 100644
--- a/pkgs/development/libraries/pyotherside/default.nix
+++ b/pkgs/development/libraries/pyotherside/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub
-, python3, qmake, qtbase, qtquickcontrols, qtsvg, ncurses }:
+, python3, qmake, qtbase, qtquickcontrols2, qtsvg, ncurses }:
 
 stdenv.mkDerivation rec {
   pname = "pyotherside";
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ qmake ];
   buildInputs = [
-    python3 qtbase qtquickcontrols qtsvg ncurses
+    python3 qtbase qtquickcontrols2 qtsvg ncurses
   ];
 
   patches = [ ./qml-path.patch ];

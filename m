From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.3.0.1
Date: Sat, 06 Aug 2022 14:29:50 +0000
Message-ID: <185420.patch.cadc48405529@nixpkgs.nixlore.dev>
In-Reply-To: <185420@nixpkgs.nixlore.dev>
References: <185420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185420/commits/cadc484055290a60ff6ef47896d44e73bdd049f1
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/zrythm/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
index 0609438b0534..5c0823719b85 100644
--- a/pkgs/applications/audio/zrythm/default.nix
+++ b/pkgs/applications/audio/zrythm/default.nix
@@ -56,19 +56,21 @@
 , xxHash
 , vamp-plugin-sdk
 , zstd
-, libadwaita
+, libadwaita-beta
 , sassc
+, libpanel
+, boost
 }:
 
 stdenv.mkDerivation rec {
   pname = "zrythm";
-  version = "1.0.0-alpha.28.1.3";
+  version = "1.0.0-beta.3.0.1";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-ERE7I6E3+RmmpnZEtcJL/1v9a37IwFauVsbJvI9gsRQ=";
+    sha256 = "sha256-KnRF+U1Wt1HT8X8OYnoGRkD3B3H3b43dMJG04coEs7U=";
   };
 
   nativeBuildInputs = [
@@ -130,8 +132,10 @@ stdenv.mkDerivation rec {
     xdg-utils
     xxHash
     zstd
-    libadwaita
+    libadwaita-beta
     sassc
+    libpanel
+    boost
   ];
 
   mesonFlags = [

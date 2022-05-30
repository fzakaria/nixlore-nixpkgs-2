From: "fedx-sudo" <fedx-sudo@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] (WIP DO NOT MERGE) zrythm 1.0.0-alpha.28.1.3 -> 1.0.0.beta.2.0
Date: Mon, 30 May 2022 18:13:47 +0000
Message-ID: <175505.patch.b08596e859c6@nixpkgs.nixlore.dev>
In-Reply-To: <175505@nixpkgs.nixlore.dev>
References: <175505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175505/commits/b08596e859c67b7fb52f0a2f2f4f644e4427f014
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/zrythm/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
index 0609438b0534..f3a58bb8c9ab 100644
--- a/pkgs/applications/audio/zrythm/default.nix
+++ b/pkgs/applications/audio/zrythm/default.nix
@@ -58,17 +58,18 @@
 , zstd
 , libadwaita
 , sassc
+, boost
 }:
 
 stdenv.mkDerivation rec {
   pname = "zrythm";
-  version = "1.0.0-alpha.28.1.3";
+  version = "1.0.0-beta.2.0";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-ERE7I6E3+RmmpnZEtcJL/1v9a37IwFauVsbJvI9gsRQ=";
+    sha256 = "sha256-wYT/3R7XRZYUpx+qNc0iWfBPISYLGiZ6GpqqvsiYP10=";
   };
 
   nativeBuildInputs = [
@@ -132,6 +133,8 @@ stdenv.mkDerivation rec {
     zstd
     libadwaita
     sassc
+    libadwaita
+    boost
   ];
 
   mesonFlags = [

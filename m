From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythia: 8.244 -> 8.245
Date: Thu, 05 Nov 2020 18:41:08 +0000
Message-ID: <102953.patch.4fd35492c8c8@nixpkgs.nixlore.dev>
In-Reply-To: <102953@nixpkgs.nixlore.dev>
References: <102953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102953/commits/4fd35492c8c81efecb967df2e64b56ed24f53644
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bugfix release for 8.2 branch.
---
 pkgs/development/libraries/physics/pythia/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/physics/pythia/default.nix b/pkgs/development/libraries/physics/pythia/default.nix
index c10e81b9a0e8..4f6a8102830d 100644
--- a/pkgs/development/libraries/physics/pythia/default.nix
+++ b/pkgs/development/libraries/physics/pythia/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "pythia";
-  version = "8.244";
+  version = "8.245";
 
   src = fetchurl {
     url = "http://home.thep.lu.se/~torbjorn/pythia8/pythia${builtins.replaceStrings ["."] [""] version}.tgz";
-    sha256 = "1jlj9hgmk2gcm5p0zqsiz0dpv9vvj8ip261si7frrwfsk7wq0j73";
+    sha256 = "05dcjzmixn5m46d2h7pdklxc591n7zgcgab30v245cpnv74yii93";
   };
 
   buildInputs = [ boost fastjet hepmc2 zlib rsync lhapdf ];

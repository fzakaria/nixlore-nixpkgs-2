From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ataripp: 1.83 -> 1.85
Date: Sat, 22 Apr 2023 10:46:03 +0000
Message-ID: <227584.patch.b824699f73ba@nixpkgs.nixlore.dev>
In-Reply-To: <227584@nixpkgs.nixlore.dev>
References: <227584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227584/commits/b824699f73ba58b1cedb2d8932fd7807bb8a910b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/atari++/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/emulators/atari++/default.nix b/pkgs/applications/emulators/atari++/default.nix
index 5e35dcaebd0f..7716e86ed183 100644
--- a/pkgs/applications/emulators/atari++/default.nix
+++ b/pkgs/applications/emulators/atari++/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "atari++";
-  version = "1.83";
+  version = "1.85";
 
   src = fetchurl {
     url = "http://www.xl-project.com/download/${pname}_${version}.tar.gz";
-    sha256 = "04fm2ic2qi4a52mi72wcaxyrpll4k8vvchx3qrik8rhg3jrxgm47";
+    sha256 = "sha256-LbGTVUs1XXR+QfDhCxX9UMkQ3bnk4z0ckl94Cwwe9IQ=";
   };
 
   buildInputs = [ libSM libX11 SDL libICE alsa-lib gcc-unwrapped libXext ];

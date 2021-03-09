From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] synthv1: 0.9.15 -> 0.9.20
Date: Tue, 09 Mar 2021 21:19:03 +0000
Message-ID: <115617.patch.6f5937ee92eb@nixpkgs.nixlore.dev>
In-Reply-To: <115617@nixpkgs.nixlore.dev>
References: <115617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115617/commits/6f5937ee92ebe8c999f4b640cd5f5021d3f56274
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/synthv1/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/synthv1/default.nix b/pkgs/applications/audio/synthv1/default.nix
index 50e16c355e2b..1a43971a90af 100644
--- a/pkgs/applications/audio/synthv1/default.nix
+++ b/pkgs/applications/audio/synthv1/default.nix
@@ -2,11 +2,11 @@
 
 mkDerivation rec {
   pname = "synthv1";
-  version = "0.9.15";
+  version = "0.9.20";
 
   src = fetchurl {
     url = "mirror://sourceforge/synthv1/${pname}-${version}.tar.gz";
-    sha256 = "047y2l7ipzv00ly54f074v6p043xjml7vz0svc7z81bhx74vs0ix";
+    sha256 = "sha256-H+cB/N4MszWMPalP8xjs3NW213zRfNkSiUcGOl86Ubw=";
   };
 
   buildInputs = [ qtbase qttools libjack2 alsaLib liblo lv2 ];

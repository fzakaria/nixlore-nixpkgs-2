From: "Tobias Poschwatta" <poschwatta@zib.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slurm: 22.05.2 -> 22.05.3
Date: Fri, 12 Aug 2022 10:57:10 +0000
Message-ID: <186265.patch.3c0495082a2d@nixpkgs.nixlore.dev>
In-Reply-To: <186265@nixpkgs.nixlore.dev>
References: <186265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186265/commits/3c0495082a2daea518f728908e8d104b4adb59e8
X-GitHub-Login: posch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bug fix release, see:
https://github.com/SchedMD/slurm/blob/slurm-22-05-3-1/NEWS
---
 pkgs/servers/computing/slurm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/computing/slurm/default.nix b/pkgs/servers/computing/slurm/default.nix
index b30cde849e0c..ace84a58f082 100644
--- a/pkgs/servers/computing/slurm/default.nix
+++ b/pkgs/servers/computing/slurm/default.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation rec {
   pname = "slurm";
-  version = "22.05.2.1";
+  version = "22.05.3.1";
 
   # N.B. We use github release tags instead of https://www.schedmd.com/downloads.php
   # because the latter does not keep older releases.
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     repo = "slurm";
     # The release tags use - instead of .
     rev = "${pname}-${builtins.replaceStrings ["."] ["-"] version}";
-    sha256 = "1zfv5n7cqqn3c78h2svjazbdkdchyrk54prn2bq5diw80wgcmyrc";
+    sha256 = "113l23zf98r2rz4smyb0lk68p5jj2gx2y2j11vvf5wq4apzyz8jf";
   };
 
   outputs = [ "out" "dev" ];

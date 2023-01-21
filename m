From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanopb: 0.4.6 -> 0.4.7
Date: Sat, 21 Jan 2023 09:23:41 +0000
Message-ID: <211895.patch.fa06861c6713@nixpkgs.nixlore.dev>
In-Reply-To: <211895@nixpkgs.nixlore.dev>
References: <211895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211895/commits/fa06861c6713eb365d19bc72b76c6fffffc32475
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nanopb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/nanopb/default.nix b/pkgs/development/libraries/nanopb/default.nix
index 5353bac3e1a3..73c53bacde2f 100644
--- a/pkgs/development/libraries/nanopb/default.nix
+++ b/pkgs/development/libraries/nanopb/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation rec {
   pname = "nanopb";
-  version = "0.4.6";
+  version = "0.4.7";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = version;
-    sha256 = "sha256-B9J+GkgOBR4iZaP6/2ykcjbkifoyhkuukkjK/CLBZj0=";
+    sha256 = "sha256-EgrEUQbxLn3Hxn33UokkkDRgkmDwCC/h6lA6YPX4yp8=";
   };
 
   nativeBuildInputs = [ cmake python3 python3.pkgs.wrapPython ];

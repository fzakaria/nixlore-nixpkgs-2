From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanopb: 0.4.6 -> 0.4.7
Date: Fri, 17 Mar 2023 13:58:42 +0000
Message-ID: <221658.patch.661fda5c2aaa@nixpkgs.nixlore.dev>
In-Reply-To: <221658@nixpkgs.nixlore.dev>
References: <221658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221658/commits/661fda5c2aaa783c5b10957277290703492b4234
X-GitHub-Login: bouk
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

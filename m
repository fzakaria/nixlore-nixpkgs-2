From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove patch in default.nix as well
Date: Thu, 18 Feb 2021 12:33:36 +0000
Message-ID: <113590.patch.9e8284afd5b4@nixpkgs.nixlore.dev>
In-Reply-To: <113590@nixpkgs.nixlore.dev>
References: <113590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113590/commits/9e8284afd5b4615359dbe12416f029b69d2aa465
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/ncompress/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/compression/ncompress/default.nix b/pkgs/tools/compression/ncompress/default.nix
index 9c2de6b96a67..617bb07dfab7 100644
--- a/pkgs/tools/compression/ncompress/default.nix
+++ b/pkgs/tools/compression/ncompress/default.nix
@@ -5,8 +5,6 @@ stdenv.mkDerivation rec {
 
   builder = ./builder.sh;
 
-  patches = [ ./makefile.patch ];
-
   src = fetchurl {
     url = "mirror://sourceforge/project/ncompress/${name}.tar.gz";
     sha256 = "004r086c11sw9vg2j3srgxpz98w8pycjl33bk3pgqnd0s92igrn4";

From: "Alex Martens" <alexmgit@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextpnr: 2021.09.27 -> 2021.11.07
Date: Sun, 07 Nov 2021 17:17:13 +0000
Message-ID: <144994.patch.89438c87060c@nixpkgs.nixlore.dev>
In-Reply-To: <144994@nixpkgs.nixlore.dev>
References: <144994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144994/commits/89438c87060c5d868c17cc75f6fbb3c3c288047f
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/nextpnr/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/nextpnr/default.nix b/pkgs/development/compilers/nextpnr/default.nix
index 07d301187a8e..a04562a0fe4f 100644
--- a/pkgs/development/compilers/nextpnr/default.nix
+++ b/pkgs/development/compilers/nextpnr/default.nix
@@ -14,14 +14,14 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "nextpnr";
-  version = "2021.09.27";
+  version = "2021.11.07";
 
   srcs = [
     (fetchFromGitHub {
       owner  = "YosysHQ";
       repo   = "nextpnr";
-      rev    = "9d8d3bdbc48133ff7758c9c5293e5904bc6e5ba7";
-      sha256 = "sha256-5Axo8qX2+ATqQ170QqfhRwYfCRQLCKBW1kc89x9XljE=";
+      rev    = "b7207b088539e7b5f34ebbd9f53f9fa14bef6e62";
+      sha256 = "0glfjhsjca2hp5yd47hmcvq9fxbl28gxn1aqlx06aybbq57g4227";
       name   = "nextpnr";
     })
     (fetchFromGitHub {

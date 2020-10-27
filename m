From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] acpica-tools: 20200430 -> 20200925
Date: Tue, 27 Oct 2020 05:51:30 +0000
Message-ID: <101821.patch.e2ea5a9c087e@nixpkgs.nixlore.dev>
In-Reply-To: <101821@nixpkgs.nixlore.dev>
References: <101821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101821/commits/e2ea5a9c087e0615771191fcf1ce967778881a4e
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New upstream release. Note: the acpinames tool has been removed upstream
since v20200528 [1]

[1] https://github.com/acpica/acpica/commit/876fd5a2e4b63c58745e6e0b27b06144817d0b7b
---
 pkgs/tools/system/acpica-tools/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/system/acpica-tools/default.nix b/pkgs/tools/system/acpica-tools/default.nix
index 62b1be619650..7bfd6f64e66d 100644
--- a/pkgs/tools/system/acpica-tools/default.nix
+++ b/pkgs/tools/system/acpica-tools/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "acpica-tools";
-  version = "20200430";
+  version = "20200925";
 
   src = fetchurl {
     url = "https://acpica.org/sites/acpica/files/acpica-unix-${version}.tar.gz";
-    sha256 = "0z19bniqsa8y0n1qrxmb6gz7m63jpwx22zgk5ablyriixhfpz07v";
+    sha256 = "12a5hd7wfwm0rcfjfxpc9zq7bxyk6mwqk74ysg34fbix3vi8hhyl";
   };
 
   NIX_CFLAGS_COMPILE = "-O3";
@@ -18,7 +18,6 @@ stdenv.mkDerivation rec {
     "acpidump"
     "acpiexec"
     "acpihelp"
-    "acpinames"
     "acpixtract"
   ];
 

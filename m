From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonDocs.pdf_a4.python37: 3.7.2 -> 3.10.1
Date: Sat, 01 Jan 2022 20:06:50 +0000
Message-ID: <153100.patch.5cb79e4b4b77@nixpkgs.nixlore.dev>
In-Reply-To: <153100@nixpkgs.nixlore.dev>
References: <153100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153100/commits/5cb79e4b4b77be8bd4cca01a0582eb90e4eeb34b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/cpython/docs/3.7-pdf-a4.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/docs/3.7-pdf-a4.nix b/pkgs/development/interpreters/python/cpython/docs/3.7-pdf-a4.nix
index 9879a26be525..c1350659b279 100644
--- a/pkgs/development/interpreters/python/cpython/docs/3.7-pdf-a4.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/3.7-pdf-a4.nix
@@ -4,11 +4,11 @@
 
 stdenv.mkDerivation rec {
   pname = "python37-docs-pdf-a4";
-  version = "3.7.2";
+  version = "3.10.1";
 
   src = fetchurl {
     url = "http://docs.python.org/ftp/python/doc/${version}/python-${version}-docs-pdf-a4.tar.bz2";
-    sha256 = "0vdx762m30hjaabn6w88awcj2qpbz0b6z59zn9wmamd35k59lfba";
+    sha256 = "sha256-GccVzywQeJunE5Y4A9NPo+P3VEUUSyQ2gVAaNTLVBo8=";
   };
   installPhase = ''
     mkdir -p $out/share/doc/python37

From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] whitespace
Date: Wed, 25 Aug 2021 22:36:45 +0000
Message-ID: <135711.patch.cae944afffc7@nixpkgs.nixlore.dev>
In-Reply-To: <135711@nixpkgs.nixlore.dev>
References: <135711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135711/commits/cae944afffc789acbea7267940cbd692dfc26a9a
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/bluespec/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/bluespec/default.nix b/pkgs/development/compilers/bluespec/default.nix
index 4ae6622b9dc7..108345ec0d9c 100644
--- a/pkgs/development/compilers/bluespec/default.nix
+++ b/pkgs/development/compilers/bluespec/default.nix
@@ -43,7 +43,7 @@ in stdenv.mkDerivation rec {
       src/comp/update-build-system.sh \
       src/comp/wrapper.sh \
 
-    # patchShebangs doesn't catch these. 
+    # patchShebangs doesn't catch these.
     substituteInPlace \
         testsuite/findfailures.csh \
         --replace '/bin/tcsh' "${tcsh}/bin/tcsh" \
@@ -107,9 +107,9 @@ in stdenv.mkDerivation rec {
     mv inst/bin $out
     mv inst/lib $out
 
-    # fragile, I know.. 
+    # fragile, I know..
     mkdir -p $doc/share/doc/bsc
-    mv inst/README $doc/share/doc/bsc 
+    mv inst/README $doc/share/doc/bsc
     mv inst/ReleaseNotes.* $doc/share/doc/bsc
     mv inst/doc/*.pdf $doc/share/doc/bsc
   '';

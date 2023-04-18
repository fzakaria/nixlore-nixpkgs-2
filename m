From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] ghostscript.tests.test-corpus-render: unstable-2020-02-19 -> unstable-2022-12-01
Date: Tue, 18 Apr 2023 06:02:32 +0000
Message-ID: <226795.patch.bcf58d912592@nixpkgs.nixlore.dev>
In-Reply-To: <226795@nixpkgs.nixlore.dev>
References: <226795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226795/commits/bcf58d9125926e68af5b3eb3f6e85a75cfbfe206
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/ghostscript/test-corpus-render.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/ghostscript/test-corpus-render.nix b/pkgs/misc/ghostscript/test-corpus-render.nix
index 97a2a834232c..26cad916e209 100644
--- a/pkgs/misc/ghostscript/test-corpus-render.nix
+++ b/pkgs/misc/ghostscript/test-corpus-render.nix
@@ -5,12 +5,12 @@
 
 stdenv.mkDerivation {
   pname = "ghostscript-test-corpus-render";
-  version = "unstable-2020-02-19";
+  version = "unstable-2022-12-01";
 
   src = fetchgit {
     url = "git://git.ghostscript.com/tests.git";
-    rev = "efdd224340d9a407ed3ec22afa1cb127c8fee73c";
-    sha256 = "1v1iqz897zzrwa8ng22zcf3y61ab5798jdwidgv10w1r9mjrl7ax";
+    rev = "e81c3a1d7c679aab8230e9152165d8cffb687242";
+    hash = "sha256-h+UHpCHASYOhf4xG6gkVJK9TEG85kE3jNx5cD1I3LQg=";
   };
 
   dontConfigure = true;

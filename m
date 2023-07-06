From: "booniepepper" <justin@so.dang.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] findup: 1.1 -> 1.1.1
Date: Thu, 06 Jul 2023 23:24:37 +0000
Message-ID: <241985.patch.753a84bfac04@nixpkgs.nixlore.dev>
In-Reply-To: <241985@nixpkgs.nixlore.dev>
References: <241985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241985/commits/753a84bfac043b30fa1dcebd4f34a829eca0685f
X-GitHub-Login: booniepepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/findup/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/findup/default.nix b/pkgs/tools/misc/findup/default.nix
index 44a9d505ce88..2f72ed952e75 100644
--- a/pkgs/tools/misc/findup/default.nix
+++ b/pkgs/tools/misc/findup/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "findup";
-  version = "1.1";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
-    owner = "hiljusti";
+    owner = "booniepepper";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-fafMBC/ibCHgC3JwCNEh74Qw/yZ+KQF//z1e+OpeGus=";
+    sha256 = "sha256-Tpyiy5oJQ04lqVEOFshFC0+90VoNILQ+N6Dd7lbuH/Q=";
   };
 
   nativeBuildInputs = [ zig ];
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   passthru.tests.version = testers.testVersion { package = findup; };
 
   meta = with lib; {
-    homepage = "https://github.com/hiljusti/findup";
+    homepage = "https://github.com/booniepepper/findup";
     description = "Search parent directories for sentinel files";
     license = licenses.mit;
     maintainers = with maintainers; [ hiljusti ];

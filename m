From: "Andreas" <github@andreasrueb.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_darwin.ios-deploy:_1.11.0_=E2=86=92_1.12.2?=
Date: Fri, 06 Oct 2023 22:38:18 +0000
Message-ID: <259471.patch.421a62c4a54a@nixpkgs.nixlore.dev>
In-Reply-To: <259471@nixpkgs.nixlore.dev>
References: <259471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259471/commits/421a62c4a54a81ff7bf6aa53aad2fbc0b4404d51
X-GitHub-Login: andreasrueb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/ios-deploy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/ios-deploy/default.nix b/pkgs/os-specific/darwin/ios-deploy/default.nix
index 6567093700df..f7d954b1c498 100644
--- a/pkgs/os-specific/darwin/ios-deploy/default.nix
+++ b/pkgs/os-specific/darwin/ios-deploy/default.nix
@@ -3,7 +3,7 @@
 # Note this is impure, using system XCode to build ios-deploy. We
 # should have a special flag for users to enable this.
 
-let version = "1.11.0";
+let version = "1.12.2";
 in stdenvNoCC.mkDerivation {
   pname = "ios-deploy";
   inherit version;
@@ -11,7 +11,7 @@ in stdenvNoCC.mkDerivation {
     owner = "ios-control";
     repo = "ios-deploy";
     rev = version;
-    sha256 = "0hqwikdrcnslx4kkw9b0n7n443gzn2gbrw15pp2fnkcw5s0698sc";
+    sha256 = "082w7j490khfpbv1diwrjixjbg9g93wdr2khyzdhv8xmzzwq4lad";
   };
   nativeBuildInputs = [ rsync ];
   buildPhase = ''

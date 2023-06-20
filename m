From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lowdown: 1.0.1 -> 1.0.2
Date: Tue, 20 Jun 2023 07:55:59 +0000
Message-ID: <238723.patch.82edada03df2@nixpkgs.nixlore.dev>
In-Reply-To: <238723@nixpkgs.nixlore.dev>
References: <238723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238723/commits/82edada03df27838222586cc135d4b6c8dca02a5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kristapsdz/lowdown/releases/tag/VERSION_1_0_2
(cherry picked from commit a6549ea283b805bf6bd6950854efd4d8f395e1a5)
---
 pkgs/tools/typesetting/lowdown/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
index 8dd9a1fd7cd0..dde9e5ac9ce6 100644
--- a/pkgs/tools/typesetting/lowdown/default.nix
+++ b/pkgs/tools/typesetting/lowdown/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lowdown";
-  version = "1.0.1";
+  version = "1.0.2";
 
   outputs = [ "out" "lib" "dev" "man" ];
 
   src = fetchurl {
     url = "https://kristaps.bsd.lv/lowdown/snapshots/lowdown-${version}.tar.gz";
-    sha512 = "2jsskdrx035vy5kyb371swcn23vj7ww1fmrsalmyp1jc3459vgh2lk4nlvrw74r93z9yyzsq9vra2sspx173cpjlr8lyyqdw5h91lms";
+    sha512 = "1cizrzmldi7lrgdkpn4b6skp1b5hz2jskkbcbv9k6lmz08clm02gyifh7fgd8j2rklqsim34n5ifyg83xhsjzd57xqjys1ccjdn3a5m";
   };
 
   nativeBuildInputs = [ which ]
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
   postInstall =
     let
       inherit (stdenv.hostPlatform.extensions) sharedLibrary;
-      soVersion = "2";
+      soVersion = "3";
     in
 
     # Check that soVersion is up to date even if we are not on darwin

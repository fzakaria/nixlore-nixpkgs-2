From: "Gabriel Arazas" <foo.dogsquared@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oil: 0.12.8 -> 0.12.9
Date: Fri, 11 Nov 2022 05:25:21 +0000
Message-ID: <200645.patch.b290d00f3fcf@nixpkgs.nixlore.dev>
In-Reply-To: <200645@nixpkgs.nixlore.dev>
References: <200645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200645/commits/b290d00f3fcf7819a092509bf13ba95949766832
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/oil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/oil/default.nix b/pkgs/shells/oil/default.nix
index f1f1a913c22c..bff43f683fae 100644
--- a/pkgs/shells/oil/default.nix
+++ b/pkgs/shells/oil/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "oil";
-  version = "0.12.8";
+  version = "0.12.9";
 
   src = fetchurl {
     url = "https://www.oilshell.org/download/oil-${version}.tar.xz";
-    hash = "sha256-kQN2sYFYLlTNCjOIbf59udjmdKNhNbK6vLqkJcX1C8A=";
+    hash = "sha256-HY/SZiVOfOrA69gGxEp+qdRnuTJ72XveAk9Xp45zcf8=";
   };
 
   postPatch = ''

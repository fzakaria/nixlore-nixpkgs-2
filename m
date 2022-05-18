From: "Lee Jong Hoon" <plumpmath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/33] change jdk to graalvm11-ce
Date: Wed, 18 May 2022 03:20:26 +0000
Message-ID: <173452.patch.71c410224289@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452/commits/71c41022428966e039025ff5b055f35d6698d672
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

change jdk to graalvm11-ce
---
 pkgs/development/interpreters/clojure/nbb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/clojure/nbb/default.nix b/pkgs/development/interpreters/clojure/nbb/default.nix
index e22aab6e16a5..99bc30c0f42b 100644
--- a/pkgs/development/interpreters/clojure/nbb/default.nix
+++ b/pkgs/development/interpreters/clojure/nbb/default.nix
@@ -5,7 +5,7 @@
 , cacert
 , clojure
 , git
-, jdk
+, graalvm11-ce
 , nbb
 , nodejs
 , fetchFromGitHub
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  buildInputs = [ babashka cacert git jdk nodejs clojure ];
+  buildInputs = [ babashka cacert git graalvm11-ce nodejs clojure ];
 
   configurePhase = ''
     runHook preConfigure

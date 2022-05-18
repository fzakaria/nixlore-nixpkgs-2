From: "Lee Jong Hoon" <plumpmath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/33] add clojure at buildInputs
Date: Wed, 18 May 2022 03:20:20 +0000
Message-ID: <173452.patch.e576f3cec32f@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452/commits/e576f3cec32f651a1a6331cf0020c9e94e8e69cf
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add clojure at buildInputs
---
 pkgs/development/interpreters/clojure/nbb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/clojure/nbb/default.nix b/pkgs/development/interpreters/clojure/nbb/default.nix
index 51cd8b2c8dd6..b32419366376 100644
--- a/pkgs/development/interpreters/clojure/nbb/default.nix
+++ b/pkgs/development/interpreters/clojure/nbb/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  buildInputs = [ babashka cacert git jdk nodejs ];
+  buildInputs = [ babashka cacert git jdk nodejs clojure ];
 
   configurePhase = ''
     runHook preConfigure

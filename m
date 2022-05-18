From: "Lee Jong Hoon" <plumpmath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/33] Update default.nix
Date: Wed, 18 May 2022 03:20:38 +0000
Message-ID: <173452.patch.ae3683c8bbc7@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452/commits/ae3683c8bbc7d44bc524b72f7a004dad5c96543a
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/clojure/nbb/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/interpreters/clojure/nbb/default.nix b/pkgs/development/interpreters/clojure/nbb/default.nix
index ecf8784dff01..c3db93f39275 100644
--- a/pkgs/development/interpreters/clojure/nbb/default.nix
+++ b/pkgs/development/interpreters/clojure/nbb/default.nix
@@ -68,7 +68,6 @@ stdenv.mkDerivation rec {
   '';
 
   doInstallCheck = true;
-  
   installCheckPhase = ''
     [ $($out/bin/nbb -e '(+ 1 2)') = '3' ]
   '';

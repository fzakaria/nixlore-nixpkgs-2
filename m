From: "Lee Jong Hoon" <plumpmath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/33] review Changes requested
Date: Wed, 18 May 2022 03:20:18 +0000
Message-ID: <173452.patch.05b8fa7452f7@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452/commits/05b8fa7452f7ab7494ae9fbf8f2c4cfb186534f8
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/clojure/nbb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/clojure/nbb/default.nix b/pkgs/development/interpreters/clojure/nbb/default.nix
index 35f29bdd58e4..7a141e24386d 100644
--- a/pkgs/development/interpreters/clojure/nbb/default.nix
+++ b/pkgs/development/interpreters/clojure/nbb/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "babashka";
     repo = pname;
-    rev = "release_v${version}";
+    rev = "v${version}";
     sha256 = "2H+mDleLp3PQCByRDJtSnuBf7dRhnZAUBOdQ/vHsYgE=";
   };
 

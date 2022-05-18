From: "Lee Jong Hoon" <plumpmath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/33] fix sha256
Date: Wed, 18 May 2022 03:20:19 +0000
Message-ID: <173452.patch.0be61558b93d@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452/commits/0be61558b93d2e12ab63a4ba989da97bdc32e337
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/clojure/nbb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/clojure/nbb/default.nix b/pkgs/development/interpreters/clojure/nbb/default.nix
index 7a141e24386d..51cd8b2c8dd6 100644
--- a/pkgs/development/interpreters/clojure/nbb/default.nix
+++ b/pkgs/development/interpreters/clojure/nbb/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     owner = "babashka";
     repo = pname;
     rev = "v${version}";
-    sha256 = "2H+mDleLp3PQCByRDJtSnuBf7dRhnZAUBOdQ/vHsYgE=";
+    sha256 = "1hlpn83mmjvc4n7zkqlcbdjjm8v3qs1q56ywgsg0snqdqayw11yf";
   };
 
   nativeBuildInputs = [ makeWrapper ];

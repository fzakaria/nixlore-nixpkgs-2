From: "Lee Jong Hoon" <plumpmath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/33] change sha256
Date: Wed, 18 May 2022 03:20:23 +0000
Message-ID: <173452.patch.fb2d3324400b@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452/commits/fb2d3324400b2997d58ca067ac75ed1bacddc9cb
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

change sha256
---
 pkgs/development/interpreters/clojure/nbb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/clojure/nbb/default.nix b/pkgs/development/interpreters/clojure/nbb/default.nix
index c29207e29293..c5382ff10fb4 100644
--- a/pkgs/development/interpreters/clojure/nbb/default.nix
+++ b/pkgs/development/interpreters/clojure/nbb/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     owner = "babashka";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1hlpn83mmjvc4n7zkqlcbdjjm8v3qs1q56ywgsg0snqdqayw11yf";
+    sha256 = "OCcX3WcbhllQJFlr6lM46H0194JYuhOljdmuc3TG6WA";
   };
 
   nativeBuildInputs = [ makeWrapper ];

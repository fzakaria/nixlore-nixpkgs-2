From: "Lee Jong Hoon" <plumpmath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/33] Update default.nix
Date: Wed, 18 May 2022 03:20:25 +0000
Message-ID: <173452.patch.877c2d1e7233@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452/commits/877c2d1e72337feb7cf6c233e7168536f12e1299
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/clojure/nbb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/clojure/nbb/default.nix b/pkgs/development/interpreters/clojure/nbb/default.nix
index 33aca09d33e6..e22aab6e16a5 100644
--- a/pkgs/development/interpreters/clojure/nbb/default.nix
+++ b/pkgs/development/interpreters/clojure/nbb/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     owner = "babashka";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1uxrksaOefEW6+4nM+mkq9plxpKbQDZjfQgXn0h2wo0=";
+    sha256 = "sha256-OCcX3WcbhllQJFlr6lM46H0194JYuhOljdmuc3TG6WA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];

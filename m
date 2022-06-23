From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/typesetting/htmldoc/default.nix
Date: Thu, 23 Jun 2022 12:40:01 +0000
Message-ID: <178725.patch.03eab1aeb955@nixpkgs.nixlore.dev>
In-Reply-To: <178725@nixpkgs.nixlore.dev>
References: <178725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178725/commits/03eab1aeb95589429b4e4d01fd18e7fe20a1df0d
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/htmldoc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/htmldoc/default.nix b/pkgs/tools/typesetting/htmldoc/default.nix
index 19e69c962c9b..c3e5c66ba56f 100644
--- a/pkgs/tools/typesetting/htmldoc/default.nix
+++ b/pkgs/tools/typesetting/htmldoc/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
   version = "1.9.16";
   src = fetchFromGitHub {
     owner = "michaelrsweet";
-    repo = pname;
+    repo = "htmldoc";
     rev = "v${version}";
     sha256 = "117cj5sfzl18gan53ld8lxb0wycizcp9jcakcs3nsvnss99rw3a6";
   };

From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/servers/code-server/default.nix
Date: Fri, 02 Apr 2021 12:49:14 +0000
Message-ID: <118317.patch.40f9a1ca9e36@nixpkgs.nixlore.dev>
In-Reply-To: <118317@nixpkgs.nixlore.dev>
References: <118317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118317/commits/40f9a1ca9e361858bc1eb584a147156a157207e5
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/code-server/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
index d96c7bd5a733..a4fd6d9c6354 100644
--- a/pkgs/servers/code-server/default.nix
+++ b/pkgs/servers/code-server/default.nix
@@ -19,7 +19,7 @@ in stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "cdr";
     repo = "code-server";
-    rev = "${commit}";
+    rev = commit;
     sha256 = "0jgmf8d7hki1iv6yy1z0s5qjyxchxnwj8kv53jrwkllim08swbi3";
   };
 

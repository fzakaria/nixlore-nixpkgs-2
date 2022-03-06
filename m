From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] wasilibc: clarify meta.license
Date: Sun, 06 Mar 2022 23:21:54 +0000
Message-ID: <163077.patch.1d8ab30ad102@nixpkgs.nixlore.dev>
In-Reply-To: <163077@nixpkgs.nixlore.dev>
References: <163077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163077/commits/1d8ab30ad102528dca078fd4f8cf1ce371d3bfac
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM-exception applies to Apache-2.0 and not to MIT
---
 pkgs/development/libraries/wasilibc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/wasilibc/default.nix b/pkgs/development/libraries/wasilibc/default.nix
index 56ed7367b2b2..077ea099ac14 100644
--- a/pkgs/development/libraries/wasilibc/default.nix
+++ b/pkgs/development/libraries/wasilibc/default.nix
@@ -26,6 +26,6 @@ stdenv.mkDerivation {
     homepage    = "https://wasi.dev";
     platforms   = platforms.wasi;
     maintainers = [ maintainers.matthewbauer ];
-    license = with licenses; [ asl20 mit llvm-exception ];
+    license = with licenses; [ asl20 /* WITH */ llvm-exception /* AND */ mit ];
   };
 }

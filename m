From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opa: restrict platforms
Date: Sun, 22 Jan 2023 00:26:30 +0000
Message-ID: <212016.patch.b31ae5b7b207@nixpkgs.nixlore.dev>
In-Reply-To: <212016@nixpkgs.nixlore.dev>
References: <212016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212016/commits/b31ae5b7b207cd9870b97bd50d419d0e815b95b9
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/opa/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/opa/default.nix b/pkgs/development/compilers/opa/default.nix
index e4cd191683c9..2843625daef2 100644
--- a/pkgs/development/compilers/opa/default.nix
+++ b/pkgs/development/compilers/opa/default.nix
@@ -73,6 +73,6 @@ stdenv.mkDerivation rec {
     homepage = "http://opalang.org/";
     license = lib.licenses.gpl3;
     maintainers = [ ];
-    platforms = with lib.platforms; unix;
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
   };
 }

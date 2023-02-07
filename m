From: "amesgen" <amesgen@amesgen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wizer: add amesgen as maintainer
Date: Tue, 07 Feb 2023 20:53:53 +0000
Message-ID: <215184.patch.258d80b66c1e@nixpkgs.nixlore.dev>
In-Reply-To: <215184@nixpkgs.nixlore.dev>
References: <215184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215184/commits/258d80b66c1eed2a54bdb2a4cfd4156b7a5a9e9d
X-GitHub-Login: amesgen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/wizer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/wizer/default.nix b/pkgs/development/tools/wizer/default.nix
index f79c96f54518..5c931770ac0a 100644
--- a/pkgs/development/tools/wizer/default.nix
+++ b/pkgs/development/tools/wizer/default.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage rec {
     description = "The WebAssembly pre-initializer";
     homepage = "https://github.com/bytecodealliance/wizer";
     license = licenses.asl20;
-    maintainers = with maintainers; [ lucperkins ];
+    maintainers = with maintainers; [ lucperkins amesgen ];
     broken = stdenv.isx86_64 && stdenv.isDarwin;
   };
 }

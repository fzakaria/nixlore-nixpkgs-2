From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ueberzugpp: mark as broken on darwin
Date: Fri, 12 May 2023 11:02:44 +0000
Message-ID: <231450.patch.949b2c6f1611@nixpkgs.nixlore.dev>
In-Reply-To: <231450@nixpkgs.nixlore.dev>
References: <231450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231450/commits/949b2c6f16116caa504d859ce2bdfb87c333cd30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/ueberzugpp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/ueberzugpp/default.nix b/pkgs/tools/graphics/ueberzugpp/default.nix
index 6e0c2f081297..e3c83456531c 100644
--- a/pkgs/tools/graphics/ueberzugpp/default.nix
+++ b/pkgs/tools/graphics/ueberzugpp/default.nix
@@ -69,6 +69,6 @@ stdenv.mkDerivation rec {
     mainProgram = "ueberzug";
     maintainers = with maintainers; [ aleksana ];
     platforms = platforms.unix;
-    broken = stdenv.isDarwin && stdenv.isx86_64;
+    broken = stdenv.isDarwin;
   };
 }

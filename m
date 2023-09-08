From: "Tiaguinho" <tiagodinis33@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bun: add coffeeispower as a maintainer
Date: Fri, 08 Sep 2023 14:22:32 +0000
Message-ID: <254046.patch.e89c1a37c187@nixpkgs.nixlore.dev>
In-Reply-To: <254046@nixpkgs.nixlore.dev>
References: <254046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254046/commits/e89c1a37c187b2968ec54d74ad821eb2414244f6
X-GitHub-Login: coffeeispower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/bun/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
index 12c77b3b6540..ef1e19a3daf7 100644
--- a/pkgs/development/web/bun/default.nix
+++ b/pkgs/development/web/bun/default.nix
@@ -76,7 +76,7 @@ stdenvNoCC.mkDerivation rec {
       mit # bun core
       lgpl21Only # javascriptcore and webkit
     ];
-    maintainers = with maintainers; [ DAlperin jk thilobillerbeck cdmistman ];
+    maintainers = with maintainers; [ DAlperin jk thilobillerbeck cdmistman coffeeispower ];
     platforms = builtins.attrNames passthru.sources;
   };
 }

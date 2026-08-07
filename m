From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] rhttp: fix version date
Date: Fri, 07 Aug 2026 01:27:18 +0000
Message-ID: <550063.patch.b06188f2b9f5@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/b06188f2b9f59472aa941b3707dc96237e4854a3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/1buran/rHttp/commit/9b7da3a0f7c2e35c9d326e7920ded15f806f8113 was made at 2024-04-16
---
 pkgs/by-name/rh/rhttp/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rh/rhttp/package.nix b/pkgs/by-name/rh/rhttp/package.nix
index d433cc931fb0..6321c35547b7 100644
--- a/pkgs/by-name/rh/rhttp/package.nix
+++ b/pkgs/by-name/rh/rhttp/package.nix
@@ -5,7 +5,7 @@
 }:
 buildGoModule {
   pname = "rhttp";
-  version = "0-unstable-2024-04-28";
+  version = "0-unstable-2024-04-16";
 
   __structuredAttrs = true;
   strictDeps = true;

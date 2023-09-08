From: "Tiaguinho" <tiagodinis33@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bun: fix changelog link
Date: Fri, 08 Sep 2023 14:22:33 +0000
Message-ID: <254046.patch.5c5416f97e05@nixpkgs.nixlore.dev>
In-Reply-To: <254046@nixpkgs.nixlore.dev>
References: <254046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254046/commits/5c5416f97e059675be9fcd36d872f86091ffe692
X-GitHub-Login: coffeeispower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/bun/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
index ef1e19a3daf7..81ec06e2d432 100644
--- a/pkgs/development/web/bun/default.nix
+++ b/pkgs/development/web/bun/default.nix
@@ -66,7 +66,7 @@ stdenvNoCC.mkDerivation rec {
   };
   meta = with lib; {
     homepage = "https://bun.sh";
-    changelog = "https://bun.sh/blog/bun-v${version}";
+    changelog = "https://bun.sh/blog/bun-v1.0"; # 1.0 changelog does not use the full version name, please change this to ${version} in the following releases
     description = "Incredibly fast JavaScript runtime, bundler, transpiler and package manager – all in one";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     longDescription = ''

From: "nbe" <aleisa.naser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodePackages.prisma: 5.0.0 -> 5.1.1
Date: Mon, 14 Aug 2023 01:11:39 +0000
Message-ID: <249007.patch.abb3b6330eb9@nixpkgs.nixlore.dev>
In-Reply-To: <249007@nixpkgs.nixlore.dev>
References: <249007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249007/commits/abb3b6330eb95609ff3f765e911ebb87892fb55a
X-GitHub-Login: thenbe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/overrides.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index c32ce3868047..4e988a2d30f9 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -367,7 +367,7 @@ final: prev: {
 
     src = fetchurl {
       url = "https://registry.npmjs.org/prisma/-/prisma-${version}.tgz";
-      hash = "sha256-0NxYp+W2KbR3xEV2OCXCIL3RqkvLfJHNKgl/PxapVbI=";
+      hash = "sha256-gikKT2iUdSb7/qOpJNiukbm35ggLcI2Y24uuGIqpSbE=";
     };
     postInstall = with pkgs; ''
       wrapProgram "$out/bin/prisma" \

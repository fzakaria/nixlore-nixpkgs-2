From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] solanum: 0-unstable-2026-09-22 -> 0-unstable-2026-12-09
Date: Sun, 13 Dec 2026 14:46:50 +0000
Message-ID: <601883.patch.ee4550f69c7a@nixpkgs.nixlore.dev>
In-Reply-To: <601883@nixpkgs.nixlore.dev>
References: <601883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601883/commits/ee4550f69c7adbc518bbfdd330ffed2aefbbaa10
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/solanum-ircd/solanum/compare/03503ff488ea5757a0fdfd62b7509b02b41904ab...bf174f6e80c828a6019d5c2c0f35d93c95ad6b02

(cherry picked from commit 2dbb5bd1865bad768bfb652fac81210f4363c192)
---
 pkgs/by-name/so/solanum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solanum/package.nix b/pkgs/by-name/so/solanum/package.nix
index 5ab017dbeded..885942775455 100644
--- a/pkgs/by-name/so/solanum/package.nix
+++ b/pkgs/by-name/so/solanum/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "solanum";
-  version = "0-unstable-2026-09-22";
+  version = "0-unstable-2026-12-09";
 
   src = fetchFromGitHub {
     owner = "solanum-ircd";
     repo = "solanum";
-    rev = "03503ff488ea5757a0fdfd62b7509b02b41904ab";
-    hash = "sha256-Z6ujkb4VzgoMdUKnKoUdDpX8DDjxcb06YqrbojNXfFc=";
+    rev = "bf174f6e80c828a6019d5c2c0f35d93c95ad6b02";
+    hash = "sha256-LCqVLmM3W34fl8vDBavhmyLWxp4LE/F4etdrW6RRH+k=";
   };
 
   postPatch = ''

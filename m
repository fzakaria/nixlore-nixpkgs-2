From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] coc-basedpyright: fix version date
Date: Fri, 07 Aug 2026 01:27:11 +0000
Message-ID: <550063.patch.36e0306aff6d@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/36e0306aff6de2c055957eceff911bcadc88eed8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fannheyward/coc-basedpyright/commit/7d944083c7d4843b1dfa9e05014873b0b5bbb85b was made at 2025-04-07
---
 pkgs/by-name/co/coc-basedpyright/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coc-basedpyright/package.nix b/pkgs/by-name/co/coc-basedpyright/package.nix
index a5e4d87253c6..02fd474be882 100644
--- a/pkgs/by-name/co/coc-basedpyright/package.nix
+++ b/pkgs/by-name/co/coc-basedpyright/package.nix
@@ -7,7 +7,7 @@
 buildNpmPackage {
   pname = "coc-basedpyright";
   # No tagged releases, this version is inferred from <https://www.npmjs.com/package/coc-basedpyright>
-  version = "1.19.0-unstable-2025-04-30";
+  version = "1.19.0-unstable-2025-04-07";
 
   src = fetchFromGitHub {
     owner = "fannheyward";

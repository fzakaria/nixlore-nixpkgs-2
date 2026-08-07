From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] xprintidle-ng: fix version date
Date: Fri, 07 Aug 2026 01:27:12 +0000
Message-ID: <550063.patch.8a31e6c9c211@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/8a31e6c9c2117744307b4180efa12ae27177122b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/taktoa/xprintidle-ng/commit/9083ba284d9222541ce7da8dc87d5a27ef5cc592 was made at 2015-08-10
---
 pkgs/by-name/xp/xprintidle-ng/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xp/xprintidle-ng/package.nix b/pkgs/by-name/xp/xprintidle-ng/package.nix
index 8592121bd957..55c62c7a6574 100644
--- a/pkgs/by-name/xp/xprintidle-ng/package.nix
+++ b/pkgs/by-name/xp/xprintidle-ng/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xprintidle-ng";
-  version = "0-unstable-2015-09-01";
+  version = "0-unstable-2015-08-10";
 
   src = fetchFromGitHub {
     owner = "taktoa";

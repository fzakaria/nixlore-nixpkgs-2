From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] joycond: fix version date
Date: Fri, 07 Aug 2026 01:27:08 +0000
Message-ID: <550063.patch.d126ecd4fcda@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/d126ecd4fcdaf73f3d382d0f1f1386fbae6f6fa7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/DanielOgorchock/joycond/commit/0df025ac5dc284b1f31172b6b252321ba788c4de was made at 2026-02-01
---
 pkgs/by-name/jo/joycond/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/joycond/package.nix b/pkgs/by-name/jo/joycond/package.nix
index b91a66b73a3b..b6e76e124fe8 100644
--- a/pkgs/by-name/jo/joycond/package.nix
+++ b/pkgs/by-name/jo/joycond/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation {
   pname = "joycond";
-  version = "0-unstable-2026-03-02";
+  version = "0-unstable-2026-02-01";
 
   src = fetchFromGitHub {
     owner = "DanielOgorchock";

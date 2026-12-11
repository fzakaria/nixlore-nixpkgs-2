From: "Austin Eschweiler" <austin.eschweiler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] update pnpm hash
Date: Fri, 11 Dec 2026 18:59:35 +0000
Message-ID: <600960.patch.337a8ea87502@nixpkgs.nixlore.dev>
In-Reply-To: <600960@nixpkgs.nixlore.dev>
References: <600960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600960/commits/337a8ea87502cbd892d11f3c38b3c59bd848b36b
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocket-id/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index dd9dd89961c6..a0a7ceeaff71 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -69,7 +69,7 @@ buildGoModule (finalAttrs: {
     pnpmDeps = fetchPnpmDeps {
       inherit (finalAttrs) pname version src;
       fetcherVersion = 5;
-      hash = "sha256-3W/S/NPmxIaosDNLCcEjTTOGziUcIDyLFztlq/iRL44=";
+      hash = "sha256-lOwNu13Y4SJLdzG5JRlqyioP1DMyGY7ecxsT46dgLDA=";
     };
 
     env.BUILD_OUTPUT_PATH = "dist";

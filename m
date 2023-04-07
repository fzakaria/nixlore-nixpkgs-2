From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] traefik: 2.9.9 -> 2.9.10
Date: Fri, 07 Apr 2023 00:12:27 +0000
Message-ID: <225077.patch.63c7ecbafb6b@nixpkgs.nixlore.dev>
In-Reply-To: <225077@nixpkgs.nixlore.dev>
References: <225077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225077/commits/63c7ecbafb6b0679fd5fbdb136f9d9f4d0d976a7
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/traefik/traefik/compare/v2.9.9...v2.9.10

Changelog: https://github.com/traefik/traefik/raw/v2.9.10/CHANGELOG.md
---
 pkgs/servers/traefik/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/traefik/default.nix b/pkgs/servers/traefik/default.nix
index c16fe441ff00..1f8bded409f5 100644
--- a/pkgs/servers/traefik/default.nix
+++ b/pkgs/servers/traefik/default.nix
@@ -2,12 +2,12 @@
 
 buildGoModule rec {
   pname = "traefik";
-  version = "2.9.9";
+  version = "2.9.10";
 
   # Archive with static assets for webui
   src = fetchzip {
     url = "https://github.com/traefik/traefik/releases/download/v${version}/traefik-v${version}.src.tar.gz";
-    sha256 = "sha256-p5leV7Eg+BysUw4AWfhPeccc6TPhRV48T9BiDORR7Co=";
+    sha256 = "sha256-Mrdlu2SdOiMTkBXeStZaex3bVyw7vfidgOeCmhfB5Tc=";
     stripRoot = false;
   };
 

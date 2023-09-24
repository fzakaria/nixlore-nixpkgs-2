From: "ardishco" <109692107+ardishco-the-great@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Updated invalid URL
Date: Sun, 24 Sep 2023 17:19:12 +0000
Message-ID: <257110.patch.e96f5a2ce541@nixpkgs.nixlore.dev>
In-Reply-To: <257110@nixpkgs.nixlore.dev>
References: <257110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257110/commits/e96f5a2ce541e3ecc492b0b21d29f4d39863503a
X-GitHub-Login: ardishko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed the invalid pubdl.clonehero.net link to the github release link.
---
 pkgs/games/clonehero/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/clonehero/default.nix b/pkgs/games/clonehero/default.nix
index 36d76195fb9a..52a179c02ddb 100644
--- a/pkgs/games/clonehero/default.nix
+++ b/pkgs/games/clonehero/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.0.0.4080";
 
   src = fetchurl {
-    url = "https://pubdl.clonehero.net/clonehero-v${finalAttrs.version}-final/clonehero-linux.tar.xz";
+    url = "https://github.com/clonehero-game/releases/releases/download/V1.0.0.4080/CloneHero-linux.tar.xz";
     hash = "sha256-YWLV+wgQ9RfKRSSWh/x0PMjB6tFA4YpHb9WtYOOgZZI=";
   };
 

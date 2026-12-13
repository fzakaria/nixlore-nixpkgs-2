From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] samurai: add maintainer evanwporter
Date: Sun, 13 Dec 2026 00:55:57 +0000
Message-ID: <601619.patch.ef2014ee1dd0@nixpkgs.nixlore.dev>
In-Reply-To: <601619@nixpkgs.nixlore.dev>
References: <601619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601619/commits/ef2014ee1dd0a2b7c50c69b9431726fe232c9ef4
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213005557.FUi-rIANRWzsX7jVxfHbkE8gNwj6foBO3Kj5LM0MixI@z>

---
 pkgs/by-name/sa/samurai/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/samurai/package.nix b/pkgs/by-name/sa/samurai/package.nix
index a2912aaf1d82..58fc97084d9d 100644
--- a/pkgs/by-name/sa/samurai/package.nix
+++ b/pkgs/by-name/sa/samurai/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
       mit
       asl20
     ]; # see LICENSE
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ evanwporter ];
     mainProgram = "samu";
     platforms = lib.platforms.all;
   };

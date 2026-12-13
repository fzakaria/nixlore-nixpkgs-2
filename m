From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] samurai: platforms.all -> platform.unix
Date: Sun, 13 Dec 2026 00:55:58 +0000
Message-ID: <601619.patch.90b0df1045d4@nixpkgs.nixlore.dev>
In-Reply-To: <601619@nixpkgs.nixlore.dev>
References: <601619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601619/commits/90b0df1045d49345eb4ccd2c6d6d8857df0101e2
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213005558.Bjeicjvm5tElXgU_f2GKJI4HE-Lbak4ZbEbvj4-pcmY@z>

---
 pkgs/by-name/sa/samurai/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/samurai/package.nix b/pkgs/by-name/sa/samurai/package.nix
index 58fc97084d9d..6e9c90b4c671 100644
--- a/pkgs/by-name/sa/samurai/package.nix
+++ b/pkgs/by-name/sa/samurai/package.nix
@@ -48,6 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     ]; # see LICENSE
     maintainers = with lib.maintainers; [ evanwporter ];
     mainProgram = "samu";
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.unix;
   };
 })

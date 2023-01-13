From: "SubhrajyotiSen" <subhrajyoti12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maestro: 1.18.5 -> 1.19.0
Date: Fri, 13 Jan 2023 18:29:52 +0000
Message-ID: <210566.patch.ddd8303c56d4@nixpkgs.nixlore.dev>
In-Reply-To: <210566@nixpkgs.nixlore.dev>
References: <210566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210566/commits/ddd8303c56d4a75371d6503fc6895811c50ce5f3
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/maestro/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/mobile/maestro/default.nix b/pkgs/development/mobile/maestro/default.nix
index 514b5a0e8395..847789db5e47 100644
--- a/pkgs/development/mobile/maestro/default.nix
+++ b/pkgs/development/mobile/maestro/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "maestro";
-  version = "1.18.5";
+  version = "1.19.0";
 
   src = fetchurl {
     url = "https://github.com/mobile-dev-inc/maestro/releases/download/cli-${version}/maestro.zip";
-    sha256 = "1wmcvkhhb9ksy35dpp7qa6vk4726pblza869xjx56qmadd6nrrax";
+    sha256 = "1q5yz2lw3g3y11k9wgq8k5ghxmdp7c2qrz0as7r175rbmvxlf4xn";
   };
 
   dontUnpack = true;

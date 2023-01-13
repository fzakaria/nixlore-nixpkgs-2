From: "ChaosAttractor" <lostattractor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qq: move gtk3 from runtimeDependencies to buildInputs
Date: Fri, 13 Jan 2023 17:03:32 +0000
Message-ID: <210559.patch.5c1405edb947@nixpkgs.nixlore.dev>
In-Reply-To: <210559@nixpkgs.nixlore.dev>
References: <210559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210559/commits/5c1405edb9472433873522462e268046d399dc42
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/instant-messengers/qq/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/qq/default.nix b/pkgs/applications/networking/instant-messengers/qq/default.nix
index d74f7a0530c8..b7b77742ccbe 100644
--- a/pkgs/applications/networking/instant-messengers/qq/default.nix
+++ b/pkgs/applications/networking/instant-messengers/qq/default.nix
@@ -49,6 +49,7 @@ stdenv.mkDerivation {
     alsa-lib
     at-spi2-core
     cups
+    gtk3
     libdrm
     libgcrypt
     libkrb5
@@ -58,7 +59,6 @@ stdenv.mkDerivation {
   ];
 
   runtimeDependencies = [
-    gtk3
     (lib.getLib systemd)
   ];
 

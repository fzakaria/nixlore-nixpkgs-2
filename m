From: "Thanh-Viet Nguyen" <topologicrose@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Correcting to SRI
Date: Mon, 10 Apr 2023 09:39:52 +0000
Message-ID: <225556.patch.b2cfae920766@nixpkgs.nixlore.dev>
In-Reply-To: <225556@nixpkgs.nixlore.dev>
References: <225556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225556/commits/b2cfae9207661e0cbb8a1212c3765eac8bd5293c
X-GitHub-Login: yVieta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/flatpak/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/flatpak/default.nix b/pkgs/development/libraries/flatpak/default.nix
index 58df08dc89af..a384c28c1371 100644
--- a/pkgs/development/libraries/flatpak/default.nix
+++ b/pkgs/development/libraries/flatpak/default.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/flatpak/flatpak/releases/download/${finalAttrs.version}/flatpak-${finalAttrs.version}.tar.xz";
-    sha256 = "8a34dbd0b67c434e7598b98ec690953d046f0db26e480aeafb46d72aec716799"; # Taken from https://github.com/flatpak/flatpak/releases/
+    hash = "sha256-ijTb0LZ8Q051mLmOxpCVPQRvDbJuSArq+0bXKuxxZ5k=";
   };
 
   patches = [

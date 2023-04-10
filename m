From: "Thanh-Viet Nguyen" <topologicrose@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] flatpak version 1.14.4
Date: Mon, 10 Apr 2023 09:39:51 +0000
Message-ID: <225556.patch.a372f6262756@nixpkgs.nixlore.dev>
In-Reply-To: <225556@nixpkgs.nixlore.dev>
References: <225556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225556/commits/a372f6262756ecfced538dc9cb9bad35f093b0c7
X-GitHub-Login: yVieta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/flatpak/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/flatpak/default.nix b/pkgs/development/libraries/flatpak/default.nix
index 42628239b988..58df08dc89af 100644
--- a/pkgs/development/libraries/flatpak/default.nix
+++ b/pkgs/development/libraries/flatpak/default.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/flatpak/flatpak/releases/download/${finalAttrs.version}/flatpak-${finalAttrs.version}.tar.xz";
-    sha256 = "sha256-ijTb0LZ8Q051mLmOxpCVPQRvDbJuSArq+0bXKuxxZ5k="; # Taken from https://github.com/flatpak/flatpak/releases/
+    sha256 = "8a34dbd0b67c434e7598b98ec690953d046f0db26e480aeafb46d72aec716799"; # Taken from https://github.com/flatpak/flatpak/releases/
   };
 
   patches = [

From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shairport-sync: fixup airplay support in snapserver
Date: Sat, 05 Feb 2022 04:24:43 +0000
Message-ID: <158198.patch.de410e3bbaaf@nixpkgs.nixlore.dev>
In-Reply-To: <158198@nixpkgs.nixlore.dev>
References: <158198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158198/commits/de410e3bbaaf12bf0a5627ada4ce12d25cd1d2b5
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Arthur Gautier <baloo@superbaloo.net>
---
 pkgs/servers/shairport-sync/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/shairport-sync/default.nix b/pkgs/servers/shairport-sync/default.nix
index ed3c0dcc7f9d..06b61e6e3175 100644
--- a/pkgs/servers/shairport-sync/default.nix
+++ b/pkgs/servers/shairport-sync/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--with-alsa" "--with-pipe" "--with-pa" "--with-stdout"
-    "--with-avahi" "--with-ssl=openssl" "--with-soxr"
+    "--with-avahi" "--with-ssl=openssl" "--with-soxr" "--with-metadata"
     "--without-configfiles"
     "--sysconfdir=/etc"
   ];

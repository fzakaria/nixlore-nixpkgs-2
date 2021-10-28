From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ikiwiki: Make myself a maintainer
Date: Thu, 28 Oct 2021 09:48:35 +0000
Message-ID: <143344.patch.d38e03f307d1@nixpkgs.nixlore.dev>
In-Reply-To: <143344@nixpkgs.nixlore.dev>
References: <143344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143344/commits/d38e03f307d1a8d4229b38d3e330d8d1af7e6626
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 476635afe17 ("Drop myself from meta.maintainers for most
packages.", 2021-10-14), the package is not officially maintained and
would deserve some care.
---
 pkgs/applications/misc/ikiwiki/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/ikiwiki/default.nix b/pkgs/applications/misc/ikiwiki/default.nix
index 8b72647574e6..63e960ef8f5c 100644
--- a/pkgs/applications/misc/ikiwiki/default.nix
+++ b/pkgs/applications/misc/ikiwiki/default.nix
@@ -74,5 +74,6 @@ stdenv.mkDerivation rec {
     homepage = "http://ikiwiki.info/";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
+    maintainers = [ maintainers.wentasah ];
   };
 }

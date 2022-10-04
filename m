From: "Solene Rapenne" <solene.rapenne@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] musikcube: add srapenne as maintainer
Date: Tue, 04 Oct 2022 20:41:24 +0000
Message-ID: <194484.patch.7e780b307986@nixpkgs.nixlore.dev>
In-Reply-To: <194484@nixpkgs.nixlore.dev>
References: <194484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194484/commits/7e780b307986e447cca19d55201132a4708a0140
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/musikcube/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/musikcube/default.nix b/pkgs/applications/audio/musikcube/default.nix
index b19e22eeeba4..28f9edf9c5b5 100644
--- a/pkgs/applications/audio/musikcube/default.nix
+++ b/pkgs/applications/audio/musikcube/default.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "A fully functional terminal-based music player, library, and streaming audio server";
     homepage = "https://musikcube.com/";
-    maintainers = [ maintainers.aanderse ];
+    maintainers = [ maintainers.aanderse maintainers.srapenne ];
     license = licenses.bsd3;
     platforms = platforms.all;
   };

From: "Chris Double" <chris.double@double.co.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] freenet: remove myself as maintainer
Date: Mon, 09 Nov 2020 08:46:00 +0000
Message-ID: <103189.patch.0cdbba10bae8@nixpkgs.nixlore.dev>
In-Reply-To: <103189@nixpkgs.nixlore.dev>
References: <103189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103189/commits/0cdbba10bae8eeac9df2d944259f6d2d9cc72c1b
X-GitHub-Login: doublec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/freenet/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/freenet/default.nix b/pkgs/applications/networking/p2p/freenet/default.nix
index 017f059ff6c3..d50f5a679316 100644
--- a/pkgs/applications/networking/p2p/freenet/default.nix
+++ b/pkgs/applications/networking/p2p/freenet/default.nix
@@ -74,7 +74,7 @@ in stdenv.mkDerivation {
     description = "Decentralised and censorship-resistant network";
     homepage = "https://freenetproject.org/";
     license = stdenv.lib.licenses.gpl2Plus;
-    maintainers = [ stdenv.lib.maintainers.doublec ];
+    maintainers = [ ];
     platforms = with stdenv.lib.platforms; linux;
   };
 }

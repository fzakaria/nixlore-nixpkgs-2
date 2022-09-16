From: =?utf-8?q?S=C3=A9bastien_Maret?= <sebastien.maret@univ-grenoble-alpes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gildas: mark as broken on aarch64-darwin
Date: Fri, 16 Sep 2022 14:00:45 +0000
Message-ID: <191498.patch.a332c25bb366@nixpkgs.nixlore.dev>
In-Reply-To: <191498@nixpkgs.nixlore.dev>
References: <191498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191498/commits/a332c25bb366021d0db9c047497e3fbb79231158
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/astronomy/gildas/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/astronomy/gildas/default.nix b/pkgs/applications/science/astronomy/gildas/default.nix
index 82efb5086446..0a98c1b7a03b 100644
--- a/pkgs/applications/science/astronomy/gildas/default.nix
+++ b/pkgs/applications/science/astronomy/gildas/default.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation rec {
     license = lib.licenses.free;
     maintainers = [ lib.maintainers.bzizou lib.maintainers.smaret ];
     platforms = lib.platforms.all;
+    broken = stdenv.isDarwin && stdenv.isAarch64;
   };
 
 }

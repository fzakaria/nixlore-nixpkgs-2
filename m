From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add myself as maintainer
Date: Fri, 22 Apr 2022 10:23:35 +0000
Message-ID: <169757.patch.c65754b8db35@nixpkgs.nixlore.dev>
In-Reply-To: <169757@nixpkgs.nixlore.dev>
References: <169757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169757/commits/c65754b8db35aa165763b2e688ea38787f9b1817
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/coyim/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/coyim/default.nix b/pkgs/applications/networking/instant-messengers/coyim/default.nix
index d480a150ce1c..81b38f8df313 100644
--- a/pkgs/applications/networking/instant-messengers/coyim/default.nix
+++ b/pkgs/applications/networking/instant-messengers/coyim/default.nix
@@ -23,6 +23,6 @@ buildGoPackage rec {
     homepage = "https://coy.im/";
     license = licenses.gpl3;
     platforms = platforms.linux;
-    broken = true; #fails to build with go >= 1.16
+    maintainers = with maintainers; [ onny ];
   };
 }

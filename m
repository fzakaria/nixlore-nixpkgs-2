From: "genofire" <geno+dev@fireorbit.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] gotify-desktop: add maintainer genofire (me)
Date: Sat, 20 Nov 2021 23:32:35 +0000
Message-ID: <146820.patch.d8dcb1c849c8@nixpkgs.nixlore.dev>
In-Reply-To: <146820@nixpkgs.nixlore.dev>
References: <146820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146820/commits/d8dcb1c849c815302b43d03dad7be1a9672e5c62
X-GitHub-Login: jakobneufeld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gotify-desktop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/gotify-desktop/default.nix b/pkgs/tools/misc/gotify-desktop/default.nix
index 350f29ec52b0..1da729c706d4 100644
--- a/pkgs/tools/misc/gotify-desktop/default.nix
+++ b/pkgs/tools/misc/gotify-desktop/default.nix
@@ -21,6 +21,6 @@ rustPlatform.buildRustPackage rec {
     description = "Small Gotify daemon to send messages as desktop notifications";
     homepage = "https://github.com/desbma/gotify-desktop";
     license = licenses.gpl3Plus;
-    maintainers = [ maintainers.bryanasdev000 ];
+    maintainers = with maintainers; [ bryanasdev000 genofire ];
   };
 }

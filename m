From: "Giulio De Pasquale" <github@depasquale.giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sdl: Better comment for pkg-config patches
Date: Fri, 14 Oct 2022 14:01:15 +0000
Message-ID: <195981.patch.92ac54a29476@nixpkgs.nixlore.dev>
In-Reply-To: <195981@nixpkgs.nixlore.dev>
References: <195981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195981/commits/92ac54a2947680bf0dd18a4e0cba77ce3bf5ba61
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/SDL/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/SDL/default.nix b/pkgs/development/libraries/SDL/default.nix
index 073f4686c1ab..e45b4cf31fd6 100644
--- a/pkgs/development/libraries/SDL/default.nix
+++ b/pkgs/development/libraries/SDL/default.nix
@@ -109,7 +109,7 @@ stdenv.mkDerivation rec {
       url = "https://github.com/libsdl-org/SDL-1.2/commit/d7e00208738a0bc6af302723fe64908ac35b777b.patch";
       sha256 = "sha256-fuxXsqZW94/C8CKu9LakppCU4zHupj66O2MngQ4BO9o=";
     })
-    # pkg-config support in in sdl.m4.
+    # Add pkg-config support in sdl.m4
 	  # Using unofficial mirror because git import issue:
 	  # https://github.com/libsdl-org/SDL/issues/5220
     (fetchpatch {

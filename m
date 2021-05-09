From: "Zach" <zach@hipcreativeinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] deleted a debugging line.
Date: Sun, 09 May 2021 19:10:46 +0000
Message-ID: <122374.patch.5f23c1d30a51@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374/commits/5f23c1d30a513c3d14ad201f00c063a59f2fb5c9
X-GitHub-Login: ydlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/build-mix.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index 5690545869c3..9543e323a11e 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -47,7 +47,6 @@ let
       do
         for dir in $(ls $lib)
         do
-          echo $lib
           dest=$(echo "$dir" | cut -d '-' -f1)
           [[ $MIX_DEBUG -eq 1 ]] && echo "Linking $lib/$dir to _build/$MIX_ENV/lib/$dest"
           ln -s $lib/$dir _build/$MIX_ENV/lib/$dest

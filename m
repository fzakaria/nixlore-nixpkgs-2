From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/tools/graphics/pngtools/default.nix
Date: Sat, 23 Apr 2022 00:23:00 +0000
Message-ID: <169875.patch.268c17298a23@nixpkgs.nixlore.dev>
In-Reply-To: <169875@nixpkgs.nixlore.dev>
References: <169875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169875/commits/268c17298a23dedcca5a435d4ee6b3a87dd5ad09
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mario Rodas <marsam@users.noreply.github.com>
---
 pkgs/tools/graphics/pngtools/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/graphics/pngtools/default.nix b/pkgs/tools/graphics/pngtools/default.nix
index 9bbd1eea4090..563c8af50ae8 100644
--- a/pkgs/tools/graphics/pngtools/default.nix
+++ b/pkgs/tools/graphics/pngtools/default.nix
@@ -18,5 +18,6 @@ stdenv.mkDerivation {
     description = "PNG manipulation tools";
     maintainers = with maintainers; [ zendo ];
     license = licenses.gpl2Only;
+    platforms = platforms.all;
   };
 }

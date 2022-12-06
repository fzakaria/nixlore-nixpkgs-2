From: "Vincent Laporte" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/data/fonts/amiri/default.nix
Date: Tue, 06 Dec 2022 07:25:09 +0000
Message-ID: <204744.patch.d6fd068ced89@nixpkgs.nixlore.dev>
In-Reply-To: <204744@nixpkgs.nixlore.dev>
References: <204744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204744/commits/d6fd068ced89db81da55b4c70475b8d5e2efc0f8
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7820c6aaf100723d26c39ed56a38c1e9fbdcbc8e)
---
 pkgs/data/fonts/amiri/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/data/fonts/amiri/default.nix b/pkgs/data/fonts/amiri/default.nix
index e3c21321fd9e..87185e8469fd 100644
--- a/pkgs/data/fonts/amiri/default.nix
+++ b/pkgs/data/fonts/amiri/default.nix
@@ -11,7 +11,6 @@ in fetchzip rec {
   sha256 = "sha256-hG6m/zsGoGF5/xhHz9EHVL9Sg9dlQqfXpQ/lqNyI1vU=";
 
   postFetch = ''
-    rm -rf $out/otf
     mkdir -p $out/share/fonts/truetype
     mv $out/*.ttf $out/share/fonts/truetype/
     mkdir -p $out/share/doc/${name}

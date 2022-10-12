From: "Evangelos Paterakis" <evan@geopjr.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] fix: make kakoune-cr use crystal 1.2
Date: Wed, 12 Oct 2022 01:08:56 +0000
Message-ID: <195606.patch.8a4536cba8fe@nixpkgs.nixlore.dev>
In-Reply-To: <195606@nixpkgs.nixlore.dev>
References: <195606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195606/commits/8a4536cba8feb567471da7d9174c6523eb91e375
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: M. Ian Graham <704580+miangraham@users.noreply.github.com>
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed61424497ce..a89076f081c2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8134,7 +8134,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
   };
 
-  kakoune-cr = callPackage ../tools/misc/kakoune-cr { };
+  kakoune-cr = callPackage ../tools/misc/kakoune-cr { crystal = crystal_1_2; };
 
   kbdd = callPackage ../applications/window-managers/kbdd { };
 

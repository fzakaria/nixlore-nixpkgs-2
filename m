From: "lucas lelievre" <loucass003@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/misc/chataigne/default.nix
Date: Wed, 28 Jul 2021 20:22:40 +0000
Message-ID: <131872.patch.7769d6e517b1@nixpkgs.nixlore.dev>
In-Reply-To: <131872@nixpkgs.nixlore.dev>
References: <131872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131872/commits/7769d6e517b1acf632ba69e30e23c6b69b5f697a
X-GitHub-Login: loucass003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@gmail.com>
---
 pkgs/applications/misc/chataigne/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/chataigne/default.nix b/pkgs/applications/misc/chataigne/default.nix
index 43d0ba0493de..6232608f666d 100644
--- a/pkgs/applications/misc/chataigne/default.nix
+++ b/pkgs/applications/misc/chataigne/default.nix
@@ -27,7 +27,7 @@ appimageTools.wrapType2 {
   meta = with lib; {
     description = "Artist-friendly Modular Machine for Art and Technology";
     homepage = "https://benjamin.kuperberg.fr/chataigne";
-    license = licenses.gpl2;
+    license = licenses.gpl3Only;
     maintainers = with maintainers; [ llelievr ];
     platforms = [ "x86_64-linux" ];
   };

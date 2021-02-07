From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wofi: adjust license to gpl3Only
Date: Sun, 07 Feb 2021 08:57:14 +0000
Message-ID: <112274.patch.beae3ff5dd1a@nixpkgs.nixlore.dev>
In-Reply-To: <112274@nixpkgs.nixlore.dev>
References: <112274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112274/commits/beae3ff5dd1aa1af60aeb30cfc409caa4d1a30d0
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[1] does not have the "or any later version" suffix, so wofi is
gpl3Only.

[1]: https://hg.sr.ht/~scoopta/wofi/browse/COPYING.md?rev=tip
---
 pkgs/applications/misc/wofi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/wofi/default.nix b/pkgs/applications/misc/wofi/default.nix
index f80e8191dc4b..d8af28093b9e 100644
--- a/pkgs/applications/misc/wofi/default.nix
+++ b/pkgs/applications/misc/wofi/default.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "A launcher/menu program for wlroots based wayland compositors such as sway";
     homepage = "https://hg.sr.ht/~scoopta/wofi";
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
     maintainers = with maintainers; [ elyhaka ];
     platforms = with platforms; linux;
   };

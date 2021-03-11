From: "Andrei Pampu" <pampu.s.andrei@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bazarr: change license to gpl3Only
Date: Thu, 11 Mar 2021 15:18:15 +0000
Message-ID: <115949.patch.e205cc90a49d@nixpkgs.nixlore.dev>
In-Reply-To: <115949@nixpkgs.nixlore.dev>
References: <115949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115949/commits/e205cc90a49da3ff62e9a43242f5381ff4507d67
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/bazarr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/bazarr/default.nix b/pkgs/servers/bazarr/default.nix
index 755bd8ee13bd..1356f1c7a07c 100644
--- a/pkgs/servers/bazarr/default.nix
+++ b/pkgs/servers/bazarr/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Subtitle manager for Sonarr and Radarr";
     homepage = "https://www.bazarr.media/";
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
     maintainers = with maintainers; [ xwvvvvwx ];
     platforms = platforms.all;
   };

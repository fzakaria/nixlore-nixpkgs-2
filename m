From: "Liam Diprose" <liam@liamdiprose.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zrythm: add path for fallback icons
Date: Fri, 16 Dec 2022 22:58:42 +0000
Message-ID: <206465.patch.91b2c4bf9238@nixpkgs.nixlore.dev>
In-Reply-To: <206465@nixpkgs.nixlore.dev>
References: <206465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206465/commits/91b2c4bf92381c44bb7381a174bd15026b808f17
X-GitHub-Login: liamdiprose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/zrythm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
index 9500c63a7af3..7b92626d5b33 100644
--- a/pkgs/applications/audio/zrythm/default.nix
+++ b/pkgs/applications/audio/zrythm/default.nix
@@ -160,6 +160,7 @@ stdenv.mkDerivation rec {
   preFixup = ''
     gappsWrapperArgs+=(
       --prefix GSETTINGS_SCHEMA_DIR : "$out/share/gsettings-schemas/${pname}-${version}/glib-2.0/schemas/"
+      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS"
              )
   '';
 

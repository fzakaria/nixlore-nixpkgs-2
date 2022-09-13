From: "Giulio De Pasquale" <github@depasquale.giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] libvorbis: Revert formatting. Revert to HTTPS
Date: Tue, 13 Sep 2022 11:15:15 +0000
Message-ID: <191060.patch.2e3eff3ed06c@nixpkgs.nixlore.dev>
In-Reply-To: <191060@nixpkgs.nixlore.dev>
References: <191060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191060/commits/2e3eff3ed06c3e6596361a2c8067edb11103563e
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvorbis/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libvorbis/default.nix b/pkgs/development/libraries/libvorbis/default.nix
index be9414c1bffb..aa8763d6d67b 100644
--- a/pkgs/development/libraries/libvorbis/default.nix
+++ b/pkgs/development/libraries/libvorbis/default.nix
@@ -5,8 +5,7 @@ stdenv.mkDerivation rec {
   version = "1.3.7";
 
   src = fetchurl {
-    url =
-      "http://downloads.xiph.org/releases/vorbis/${pname}-${version}.tar.xz";
+    url = "https://downloads.xiph.org/releases/vorbis/${pname}-${version}.tar.xz";
     sha256 = "0jwmf87x5sdis64rbv0l87mdpah1rbilkkxszipbzg128f9w8g5k";
   };
 

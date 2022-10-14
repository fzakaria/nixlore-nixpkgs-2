From: "Giulio De Pasquale" <github@depasquale.giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libvorbis: Revert formatting. Revert to HTTPS
Date: Fri, 14 Oct 2022 12:57:37 +0000
Message-ID: <195968.patch.5acd562a9091@nixpkgs.nixlore.dev>
In-Reply-To: <195968@nixpkgs.nixlore.dev>
References: <195968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195968/commits/5acd562a909139e9d76fd65ea3e4095681c24268
X-GitHub-Login: peperunas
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
 

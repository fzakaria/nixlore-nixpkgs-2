From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/audio/vgmstream/default.nix
Date: Thu, 03 Jun 2021 12:18:31 +0000
Message-ID: <125492.patch.f944cc7668d9@nixpkgs.nixlore.dev>
In-Reply-To: <125492@nixpkgs.nixlore.dev>
References: <125492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125492/commits/f944cc7668d9f53e6e556f5e968be321e7b6b9ec
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/vgmstream/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/vgmstream/default.nix b/pkgs/applications/audio/vgmstream/default.nix
index bd2332db9c25..a3518f23984b 100644
--- a/pkgs/applications/audio/vgmstream/default.nix
+++ b/pkgs/applications/audio/vgmstream/default.nix
@@ -16,10 +16,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ mpg123 ffmpeg libvorbis libao jansson ];
 
-  ##
-  # There's no nice way to build the audacious plugin without
-  # a circular dependency.
-  ##
+  # There's no nice way to build the audacious plugin without a circular dependency
   cmakeFlags = [ "-DBUILD_AUDACIOUS=OFF" ];
 
   preConfigure = ''

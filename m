From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/misc/somebar/default.nix
Date: Wed, 27 Jul 2022 22:40:29 +0000
Message-ID: <183164.patch.f6c7c8ca99e0@nixpkgs.nixlore.dev>
In-Reply-To: <183164@nixpkgs.nixlore.dev>
References: <183164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183164/commits/f6c7c8ca99e0e4064694be2845f50b45883d9362
X-GitHub-Login: magnouvean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/somebar/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/somebar/default.nix b/pkgs/applications/misc/somebar/default.nix
index 96c971e303f4..fbee57a13ee1 100644
--- a/pkgs/applications/misc/somebar/default.nix
+++ b/pkgs/applications/misc/somebar/default.nix
@@ -26,8 +26,8 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-snCW7dC8JI/pg1+HLjX0JXsTzwa3akA6rLcSNgKLF0c=";
   };
 
-  buildInputs = [ pango wayland wayland-protocols ];
   nativeBuildInputs = [ meson ninja pkg-config ];
+  buildInputs = [ pango wayland wayland-protocols ];
 
   prePatch = ''
     cp ${configFile} src/config.hpp

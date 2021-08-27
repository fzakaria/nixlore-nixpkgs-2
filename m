From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] hashlink: fix build
Date: Fri, 27 Aug 2021 10:42:58 +0000
Message-ID: <135894.patch.67613f4f9ff4@nixpkgs.nixlore.dev>
In-Reply-To: <135894@nixpkgs.nixlore.dev>
References: <135894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135894/commits/67613f4f9ff4d7619e5c057ba28652c0f039fd68
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/haxe-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/haxe-packages.nix b/pkgs/top-level/haxe-packages.nix
index 595486a8de90..4e004513689d 100644
--- a/pkgs/top-level/haxe-packages.nix
+++ b/pkgs/top-level/haxe-packages.nix
@@ -131,7 +131,7 @@ let
         rev = version;
         sha256 = "1bgx8pr062xsy81ygbakm3v033d68dqqx0dgfs0dczdqy8q0039k";
       };
-      nativeBuildInputs = [ haxe patchelfLatest ];
+      nativeBuildInputs = [ haxe ];
       buildInputs = [ libuv zlib libpng SDL2 libvorbis libjpeg libGL libGLU openal mbedtls mesa sqlite ];
 
       buildPhase = ''

From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] removed `xorg.libxshmfence` build input
Date: Fri, 04 Aug 2023 10:38:49 +0000
Message-ID: <247096.patch.a0374195704e@nixpkgs.nixlore.dev>
In-Reply-To: <247096@nixpkgs.nixlore.dev>
References: <247096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247096/commits/a0374195704e4ab5306e3a54993bcf585b06fcb8
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/staruml/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/staruml/default.nix b/pkgs/tools/misc/staruml/default.nix
index a3dfbbd65505..e3ce07089413 100644
--- a/pkgs/tools/misc/staruml/default.nix
+++ b/pkgs/tools/misc/staruml/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     };
 
   nativeBuildInputs = [ wrapGAppsHook dpkg ];
-  buildInputs = [ glib hicolor-icon-theme xorg.libxshmfence ];
+  buildInputs = [ glib hicolor-icon-theme ];
 
   unpackPhase = ''
     mkdir pkg

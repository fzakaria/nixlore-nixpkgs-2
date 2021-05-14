From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/window-managers/waybox/default.nix
Date: Fri, 14 May 2021 17:46:36 +0000
Message-ID: <123013.patch.b4fc303dd173@nixpkgs.nixlore.dev>
In-Reply-To: <123013@nixpkgs.nixlore.dev>
References: <123013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123013/commits/b4fc303dd173dbb697aca35a389a15572ae55f81
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/applications/window-managers/waybox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/waybox/default.nix b/pkgs/applications/window-managers/waybox/default.nix
index f6530aae8d02..ad3028b4ac03 100644
--- a/pkgs/applications/window-managers/waybox/default.nix
+++ b/pkgs/applications/window-managers/waybox/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     owner = "wizbright";
     repo = pname;
     rev = "309ccd2faf08079e698104b19eff32b3a255b947";
-    sha256 = "0kzss266jf1kgwnhk42vaakbmn269nphlq9xjsapp6mhccd9qz8v";
+    hash = "sha256-G32cGmOwmnuVlj1hCq9NRti6plJbkAktfzM4aYzQ+k8=";
   };
 
   nativeBuildInputs = [ pkg-config meson ninja ];

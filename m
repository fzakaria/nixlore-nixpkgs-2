From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] calibre: remove self-references to pname
Date: Fri, 21 Apr 2023 20:33:11 +0000
Message-ID: <227505.patch.15b6d0d76b42@nixpkgs.nixlore.dev>
In-Reply-To: <227505@nixpkgs.nixlore.dev>
References: <227505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227505/commits/15b6d0d76b4251ff674c76593b1b22b83cef257d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/calibre/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index 6e8f2b949ec5..9ab0a49d7f97 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
   version = "6.16.0";
 
   src = fetchurl {
-    url = "https://download.calibre-ebook.com/${version}/${pname}-${version}.tar.xz";
+    url = "https://download.calibre-ebook.com/${version}/calibre-${version}.tar.xz";
     hash = "sha256-2Lhp9PBZ19svq26PoldJ1H8tmt95MwY0l7+g6mPUvFI=";
   };
 

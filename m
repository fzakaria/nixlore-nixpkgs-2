From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/misc/autoconf/default.nix
Date: Wed, 16 Jun 2021 09:01:52 +0000
Message-ID: <127059.patch.e81a4c282801@nixpkgs.nixlore.dev>
In-Reply-To: <127059@nixpkgs.nixlore.dev>
References: <127059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127059/commits/e81a4c2828011a21cf305ba8756ce384c6ddddca
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/autoconf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/autoconf/default.nix b/pkgs/development/tools/misc/autoconf/default.nix
index cd0296c82503..a2c160f56622 100644
--- a/pkgs/development/tools/misc/autoconf/default.nix
+++ b/pkgs/development/tools/misc/autoconf/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   version = "2.71";
 
   src = fetchurl {
-    url = "mirror://gnu/autoconf/${pname}-${version}.tar.xz";
+    url = "mirror://gnu/autoconf/autoconf-${version}.tar.xz";
     sha256 = "197sl23irn6s9pd54rxj5vcp5y8dv65jb9yfqgr2g56cxg7q6k7i";
   };
 

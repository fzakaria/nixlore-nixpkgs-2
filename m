From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/inputmethods/footswitch/default.nix
Date: Fri, 13 Aug 2021 01:12:34 +0000
Message-ID: <133691.patch.b461164ebcf1@nixpkgs.nixlore.dev>
In-Reply-To: <133691@nixpkgs.nixlore.dev>
References: <133691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133691/commits/b461164ebcf13b62cdcd5b12bb518e5c92f2d59c
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/footswitch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/footswitch/default.nix b/pkgs/tools/inputmethods/footswitch/default.nix
index 18af6fd1cc15..9cfdbd393bd9 100644
--- a/pkgs/tools/inputmethods/footswitch/default.nix
+++ b/pkgs/tools/inputmethods/footswitch/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ hidapi ];
 
-  patchPhase = ''
+  postPatch = ''
     substituteInPlace Makefile \
       --replace /usr/local $out \
       --replace /usr/bin/install install \

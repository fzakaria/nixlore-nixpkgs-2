From: "Valery Ivanov" <ivalery111@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rizin: fix typo paraemter -> parameter
Date: Sat, 19 Mar 2022 11:36:41 +0000
Message-ID: <164849.patch.0131290c8708@nixpkgs.nixlore.dev>
In-Reply-To: <164849@nixpkgs.nixlore.dev>
References: <164849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164849/commits/0131290c87087491848e3a2ac992def88bd271bb
X-GitHub-Login: ivalery111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Valery Ivanov <ivalery111@gmail.com>
---
 pkgs/development/tools/analysis/rizin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/analysis/rizin/default.nix b/pkgs/development/tools/analysis/rizin/default.nix
index c4cdf85a7d8a..9b15cdd148d8 100644
--- a/pkgs/development/tools/analysis/rizin/default.nix
+++ b/pkgs/development/tools/analysis/rizin/default.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config meson ninja cmake (python3.withPackages (ps: [ ps.setuptools ])) ];
 
-  # meson's find_library seems to not use our compiler wrapper if static paraemter
+  # meson's find_library seems to not use our compiler wrapper if static parameter
   # is either true/false... We work around by also providing LIBRARY_PATH
   preConfigure = ''
     LIBRARY_PATH=""

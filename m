From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3.pkgs.pyunbound: inherit patches from unbound
Date: Mon, 01 Aug 2022 15:29:27 +0000
Message-ID: <184579.patch.5e718d78c1d2@nixpkgs.nixlore.dev>
In-Reply-To: <184579@nixpkgs.nixlore.dev>
References: <184579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184579/commits/5e718d78c1d2a35b22c7e831d88e6d1ff1b5bbd1
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/unbound/python.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/unbound/python.nix b/pkgs/tools/networking/unbound/python.nix
index 067f5d2b417b..8acd6ff04417 100644
--- a/pkgs/tools/networking/unbound/python.nix
+++ b/pkgs/tools/networking/unbound/python.nix
@@ -5,7 +5,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "pyunbound";
-  inherit (unbound) version src;
+  inherit (unbound) version src patches;
 
   nativeBuildInputs = [ swig ];
 

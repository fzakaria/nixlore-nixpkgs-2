From: "MayNiklas" <info@niklas-steffen.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] staruml: fix url
Date: Sat, 02 Sep 2023 16:13:25 +0000
Message-ID: <252964.patch.d1774357eb65@nixpkgs.nixlore.dev>
In-Reply-To: <252964@nixpkgs.nixlore.dev>
References: <252964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252964/commits/d1774357eb6573f38bc74b11b82897a0a5d3e4be
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/staruml/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/staruml/default.nix b/pkgs/tools/misc/staruml/default.nix
index e3ce070894139..41c47f7054c79 100644
--- a/pkgs/tools/misc/staruml/default.nix
+++ b/pkgs/tools/misc/staruml/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
   src =
     fetchurl {
-      url = "https://staruml-7a0.kxcdn.com/releases-v5/StarUML_${version}_amd64.deb";
+      url = "https://files.staruml.io/releases-v5/StarUML_${version}_amd64.deb";
       sha256 = "sha256-da1mY3OW24g6Ix0L57CBPbaMeSLzhOOjoBsyZszmNOc=";
     };
 

From: "aru-hackZ" <aru_hackZ.official@zohomail.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koreader: 2021.11 -> 2021.12
Date: Wed, 22 Dec 2021 11:03:30 +0000
Message-ID: <151738.patch.789d334f5800@nixpkgs.nixlore.dev>
In-Reply-To: <151738@nixpkgs.nixlore.dev>
References: <151738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151738/commits/789d334f58006bc5097b83890070cbdf6eafca7e
X-GitHub-Login: aruZeta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index 471f3f04297e..f23e4c832493 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -13,12 +13,12 @@
 let font-droid = nerdfonts.override { fonts = [ "DroidSansMono" ]; };
 in stdenv.mkDerivation rec {
   pname = "koreader";
-  version = "2021.11";
+  version = "2021.12";
 
   src = fetchurl {
     url =
       "https://github.com/koreader/koreader/releases/download/v${version}/koreader-${version}-amd64.deb";
-    sha256 = "sha256-5DNC0MlLB+2JBV2TADSvO40rPlvsPehfv+YE/45P2MA=";
+    sha256 = "sha256-duOIbYavqmUUkH6RthTYu/SeM8zOeeLm7CIAQwhw6AY=";
   };
 
   sourceRoot = ".";

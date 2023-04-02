From: "Stef Dunlap" <stef@kindrobot.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opera: 96.0.4693.31 -> 97.0.4719.43
Date: Sun, 02 Apr 2023 04:05:14 +0000
Message-ID: <224316.patch.ab6f21ad53ea@nixpkgs.nixlore.dev>
In-Reply-To: <224316@nixpkgs.nixlore.dev>
References: <224316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224316/commits/ab6f21ad53eaecb6bbd89a638962f82ddd87f4f4
X-GitHub-Login: kindrowboat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/opera/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/opera/default.nix b/pkgs/applications/networking/browsers/opera/default.nix
index c6d5d6f6cda4..99ec447b6db7 100644
--- a/pkgs/applications/networking/browsers/opera/default.nix
+++ b/pkgs/applications/networking/browsers/opera/default.nix
@@ -51,11 +51,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "opera";
-  version = "96.0.4693.31";
+  version = "97.0.4719.43";
 
   src = fetchurl {
     url = "${mirror}/${version}/linux/${pname}-stable_${version}_amd64.deb";
-    hash = "sha256-ygJmwwwYg5lc7rDMkc8YH7oThET+4reFqPTrojtFowQ=";
+    hash = "sha256-VZVR7oE2GJwVo1M2oHFWuzzyTphJARpeJX/tbAPvwEg=";
   };
 
   unpackPhase = "dpkg-deb -x $src .";

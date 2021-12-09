From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] pkgs/data: remove unused bindings
Date: Thu, 09 Dec 2021 17:47:00 +0000
Message-ID: <149892.patch.d03445d1129b@nixpkgs.nixlore.dev>
In-Reply-To: <149892@nixpkgs.nixlore.dev>
References: <149892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149892/commits/d03445d1129b22c320526b13f2a607d7fb0636a1
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/iosevka/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
index 04e5b48bd0bd..6a3192375d56 100644
--- a/pkgs/data/fonts/iosevka/default.nix
+++ b/pkgs/data/fonts/iosevka/default.nix
@@ -61,7 +61,7 @@ let
       (throw "no 'iosevka' package found in nodePackages")
       (throw "multiple 'iosevka' packages found in nodePackages")
       (lib.attrValues nodePackages)
-  ).override (drv: { dontNpmInstall = true; });
+  ).override (_drv: { dontNpmInstall = true; });
 in
 stdenv.mkDerivation rec {
   pname = if set != null then "iosevka-${set}" else "iosevka";

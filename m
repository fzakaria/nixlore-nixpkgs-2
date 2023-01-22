From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xtl: update hash
Date: Sun, 22 Jan 2023 12:22:02 +0000
Message-ID: <212100.patch.250ec8d7486d@nixpkgs.nixlore.dev>
In-Reply-To: <212100@nixpkgs.nixlore.dev>
References: <212100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212100/commits/250ec8d7486d117a2c9d0889777d8bc2d261df7f
X-GitHub-Login: serge-sans-paille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/xtl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/xtl/default.nix b/pkgs/development/libraries/xtl/default.nix
index a6d8a327c837..e04104939c09 100644
--- a/pkgs/development/libraries/xtl/default.nix
+++ b/pkgs/development/libraries/xtl/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     owner = "xtensor-stack";
     repo = "xtl";
     rev = version;
-    sha256 = "huCmkWyasB9EV32waBB9IY86LsSjggp0b6Wz5Op+l4w=" ;
+    hash = "sha256-Vc1VKOWmG1sAw3UQpNJAhm9PvXSqJ0iO2qLjP6/xjtI=";
   };
 
   nativeBuildInputs = [ cmake ];

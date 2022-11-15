From: "Wanja Hentze" <muvlon@hentzes.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terraria-server: 1.4.4.2 -> 1.4.4.8.1
Date: Tue, 15 Nov 2022 21:45:53 +0000
Message-ID: <201376.patch.d145c5222bdf@nixpkgs.nixlore.dev>
In-Reply-To: <201376@nixpkgs.nixlore.dev>
References: <201376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201376/commits/d145c5222bdf1c1866a69a4b1c82311cf4df8c99
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/terraria-server/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/terraria-server/default.nix b/pkgs/games/terraria-server/default.nix
index 0c7beaf5e0db..9a216cefdbce 100644
--- a/pkgs/games/terraria-server/default.nix
+++ b/pkgs/games/terraria-server/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "terraria-server";
-  version = "1.4.4.2";
+  version = "1.4.4.8.1";
   urlVersion = lib.replaceChars [ "." ] [ "" ] version;
 
   src = fetchurl {
     url = "https://terraria.org/api/download/pc-dedicated-server/terraria-server-${urlVersion}.zip";
-    sha256 = "sha256-kRqLnrLuv9hgaGcOaTQmS7auozZcEZmXmE/qcD+wRWA=";
+    sha256 = "sha256-4mM9+iE2HJnzoW4mvet3sy0mngQ62dxhxa1eDJxBGBo=";
   };
 
   buildInputs = [ file ];

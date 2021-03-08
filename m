From: "Poscat" <poscat@mail.poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] libime: 1.0.3 -> 1.0.4
Date: Mon, 08 Mar 2021 07:44:28 +0000
Message-ID: <115386.patch.291e9975ae37@nixpkgs.nixlore.dev>
In-Reply-To: <115386@nixpkgs.nixlore.dev>
References: <115386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115386/commits/291e9975ae3705ab1d35cb2b5aa2365071e602bf
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libime/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/libime/default.nix b/pkgs/development/libraries/libime/default.nix
index f9fcdedf1803..f8dd672da914 100644
--- a/pkgs/development/libraries/libime/default.nix
+++ b/pkgs/development/libraries/libime/default.nix
@@ -18,21 +18,21 @@ let
     url = "https://download.fcitx-im.org/data/lm_sc.3gm.arpa-${arpaVer}.tar.bz2";
     sha256 = "0bqy3l7mif0yygjrcm65qallszgn17mvgyxhvz7a54zaamyan6vm";
   };
-  dictVer = "20200715";
+  dictVer = "20210203";
   dict = fetchurl {
     url = "https://download.fcitx-im.org/data/dict.utf8-${dictVer}.tar.xz";
-    sha256 = "1ln7r64j8mc7wz4j0q4v8wd68wy7qqz4bz1dpxk7zqbdvza6rhr3";
+    sha256 = "1i3finrmzrfa2rqqb4jsm3nz70gbwgq3x53im0jqbkj0hg54ssrd";
   };
 in
 stdenv.mkDerivation rec {
   pname = "libime";
-  version = "1.0.3";
+  version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = "libime";
     rev = version;
-    sha256 = "sha256-Ykj4/3yKUqK0BRqW1E2zFYNgeUOXQ1DsotmKU6c8vEg=";
+    sha256 = "sha256-WWTe/TuwpICk+AXdpV7rxrKra0LBjkDxgEy6Xg29yzY=";
     fetchSubmodules = true;
   };
 

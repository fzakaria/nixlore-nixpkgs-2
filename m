From: "Basil Keeler" <basil.keeler@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/base16-schemes: unstable-2022-12-16 -> unstable-2023-05-02
Date: Wed, 21 Jun 2023 14:07:25 +0000
Message-ID: <238995.patch.220417787f05@nixpkgs.nixlore.dev>
In-Reply-To: <238995@nixpkgs.nixlore.dev>
References: <238995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238995/commits/220417787f057a3f8daf7bb8530395a0b1079f32
X-GitHub-Login: TotalChaos05
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/base16-schemes/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/themes/base16-schemes/default.nix b/pkgs/data/themes/base16-schemes/default.nix
index b4e3b1c87d6f..674eeabc6256 100644
--- a/pkgs/data/themes/base16-schemes/default.nix
+++ b/pkgs/data/themes/base16-schemes/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "base16-schemes";
-  version = "unstable-2022-12-16";
+  version = "unstable-2023-05-02";
 
   src = fetchFromGitHub {
     owner = "tinted-theming";
     repo = "base16-schemes";
-    rev = "cf6bc892a24af19e11383adedc6ce7901f133ea7";
-    sha256 = "sha256-U9pfie3qABp5sTr3M9ga/jX8C807FeiXlmEZnC4ZM58=";
+    rev = "9a4002f78dd1094c123169da243680b2fda3fe69";
+    sha256 = "sha256-AngNF++RZQB0l4M8pRgcv66pAcIPY+cCwmUOd+RBJKA=";
   };
 
   installPhase = ''

From: "JasonCG" <jcgaulin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wofi-emoji: 2022-08-19 -> 2023-06-19 officially maintained fork
Date: Tue, 05 Sep 2023 15:54:33 +0000
Message-ID: <253449.patch.b7431b194581@nixpkgs.nixlore.dev>
In-Reply-To: <253449@nixpkgs.nixlore.dev>
References: <253449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253449/commits/b7431b194581181566ecedcba2756bcd8fee67b3
X-GitHub-Login: jasoncg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/wofi-emoji/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/wofi-emoji/default.nix b/pkgs/applications/misc/wofi-emoji/default.nix
index eab1baedcac78..1657537209f87 100644
--- a/pkgs/applications/misc/wofi-emoji/default.nix
+++ b/pkgs/applications/misc/wofi-emoji/default.nix
@@ -1,19 +1,18 @@
 { stdenv, lib, fetchurl, fetchFromGitHub, jq, wofi, wtype, wl-clipboard }:
 
 let emojiJSON = fetchurl {
-  url = "https://raw.githubusercontent.com/muan/emojilib/v3.0.6/dist/emoji-en-US.json";
-  sha256 = "sha256-wf7zsIEbX/diLwmVvnN2Goxh2V5D3Z6nbEMSb5pSGt0=";
-};
+  url = "https://raw.githubusercontent.com/muan/emojilib/v3.0.10/dist/emoji-en-US.json";
+  sha256 = "sha256-UhAB5hVp5vV2d1FjIb2TBd2FJ6OPBbiP31HGAEDQFnA=";};
 in
 stdenv.mkDerivation rec {
   pname = "wofi-emoji";
-  version = "unstable-2022-08-19";
+  version = "unstable-2023-06-19";
 
   src = fetchFromGitHub {
-    owner = "dln";
+    owner = "Zeioth";
     repo = pname;
-    rev = "c5ecb4f0f164aedb046f52b5eacac889609c8522";
-    sha256 = "1wq276bhf9x24ds13b2dwa69cjnr207p6977hr4bsnczryg609rh";
+    rev = "796d688b71ac9fa1e5b2c1b9a3fa11dba801b02b";
+    sha256="sha256-HBsqekNuKqxaKaSeLboukLm4Lkg9JakPO7uN3Z8QBC8=";
   };
 
   nativeBuildInputs = [ jq ];

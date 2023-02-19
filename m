From: "Phani Rithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keynav: update
Date: Sun, 19 Feb 2023 17:16:20 +0000
Message-ID: <217188.patch.13b94f186cbe@nixpkgs.nixlore.dev>
In-Reply-To: <217188@nixpkgs.nixlore.dev>
References: <217188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217188/commits/13b94f186cbe94b43793a14b7c0d681f928a0efe
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/keynav/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/X11/keynav/default.nix b/pkgs/tools/X11/keynav/default.nix
index 847d13315f8d..4a2a0e8b5904 100644
--- a/pkgs/tools/X11/keynav/default.nix
+++ b/pkgs/tools/X11/keynav/default.nix
@@ -14,7 +14,7 @@
 , xdotool
 }:
 
-let release = "20180821"; in
+let release = "20220825"; in
 stdenv.mkDerivation {
   pname = "keynav";
   version = "0.${release}.0";
@@ -22,8 +22,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "jordansissel";
     repo = "keynav";
-    rev = "78f9e076a5618aba43b030fbb9344c415c30c1e5";
-    sha256 = "0hmc14fj612z5h7gjgk95zyqab3p35c4a99snnblzxfg0p3x2f1d";
+    rev = "28a1ba9a045c62a9d2bc5c3474a66d96c8bf5c32";
+    hash = "sha256-y4ONq6fDBFhVGASvz28zlJRXfkCE/j8GDcbq/j8xvUY=";
   };
 
   nativeBuildInputs = [ pkg-config ];

From: "Chad Jablonski" <chad@jablonski.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] programmer-calculator: 2.1 -> 2.2
Date: Sat, 27 Nov 2021 04:41:17 +0000
Message-ID: <147566.patch.7944324d80d5@nixpkgs.nixlore.dev>
In-Reply-To: <147566@nixpkgs.nixlore.dev>
References: <147566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147566/commits/7944324d80d50bdfa7649598db6a06f0620cd9bb
X-GitHub-Login: cjab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/programmer-calculator/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/math/programmer-calculator/default.nix b/pkgs/applications/science/math/programmer-calculator/default.nix
index 0238e5333577..e9c7cb985cb9 100644
--- a/pkgs/applications/science/math/programmer-calculator/default.nix
+++ b/pkgs/applications/science/math/programmer-calculator/default.nix
@@ -2,13 +2,13 @@
 
 gccStdenv.mkDerivation rec {
   pname = "programmer-calculator";
-  version = "2.1";
+  version = "2.2";
 
   src = fetchFromGitHub {
     owner = "alt-romes";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1vvpbj24ijl9ma0h669n9x0z1im3vqdf8zf2li0xf5h97b14gmv0";
+    sha256 = "sha256-JQcYCYKdjdy8U2XMFzqTH9kAQ7CFv0r+sC1YfuAm7p8=";
   };
 
   buildInputs = [ ncurses ];

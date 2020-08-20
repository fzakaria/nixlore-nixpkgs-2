From: "Akira Komamura" <akira.komamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] melpaBuild: Update package-build (2020-12-27)
Date: Thu, 20 Aug 2020 15:37:01 +0000
Message-ID: <95865.patch.822b07addebe@nixpkgs.nixlore.dev>
In-Reply-To: <95865@nixpkgs.nixlore.dev>
References: <95865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95865/commits/822b07addebedea8767fffb1a2c1d6b65da56f86
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/emacs/melpa.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/emacs/melpa.nix b/pkgs/build-support/emacs/melpa.nix
index ee7f6890966b..8d0eacd2a0a5 100644
--- a/pkgs/build-support/emacs/melpa.nix
+++ b/pkgs/build-support/emacs/melpa.nix
@@ -38,8 +38,9 @@ import ./generic.nix { inherit lib stdenv emacs texinfo; } ({
   packageBuild = fetchFromGitHub {
     owner = "melpa";
     repo = "package-build";
-    rev = "4cb0f98a21729f9ef0189f095384555c9d2b6fe4";
-    sha256 = "0ij6p7i5x0fs0yn8zxcx7gf9ldanflh7mj7mblr8snpgbzx3jwnz";
+    rev = "c40adc46ee1a29e8d7e2aa296bef335a1e4ea100";
+    sha256 = "06x20z69242i32bqjmmnjy8q4x5f0g3yyfkazkh5cm09zayri00c";
+    # date = 2020-12-27T19:45:05+01:00;
   };
 
   elpa2nix = ./elpa2nix.el;

From: "Zeref" <zeref@Gilganix.localdomain>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] reversal-icon-theme: init at 2020-10-31
Date: Sun, 01 Nov 2020 23:51:19 +0000
Message-ID: <102406.patch.db034688d24b@nixpkgs.nixlore.dev>
In-Reply-To: <102406@nixpkgs.nixlore.dev>
References: <102406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102406/commits/db034688d24b1f1de63231fa2df88d57dbfe231c
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../icons/reversal-icon-theme/default.nix     | 57 -------------------
 1 file changed, 57 deletions(-)

diff --git a/pkgs/data/icons/reversal-icon-theme/default.nix b/pkgs/data/icons/reversal-icon-theme/default.nix
index 3f11f3e5a28d..8c9d93b743b7 100644
--- a/pkgs/data/icons/reversal-icon-theme/default.nix
+++ b/pkgs/data/icons/reversal-icon-theme/default.nix
@@ -1,22 +1,7 @@
-<<<<<<< HEAD
-<<<<<<< HEAD
 { stdenv, fetchFromGitHub, gtk3, gnome-themes-extra }:
 stdenv.mkDerivation rec {
   pname = "reversal-icon-theme";
   version = "unstable-2020-10-31";
-=======
-{ stdenv, fetchFromGitHub, gtk3, gnome-themes-extra, gtk-engine-murrine, bc }:
-=======
-{ stdenv, fetchFromGitHub, gtk3, gnome-themes-extra }:
->>>>>>> 67ab5177fbf (reversal-icon-theme: gtk3 moved, bc opt-ed out.)
-stdenv.mkDerivation rec {
-  pname = "reversal-icon-theme";
-<<<<<<< HEAD
-  version = "unstable";
->>>>>>> 81ee8dca964 (reversal-icon-theme: fb6cb29 packaged by @ImExtends)
-=======
-  version = "unstable-2020-10-31";
->>>>>>> 910e16a6f9e (Fixed wrong installation directory + date.)
 
   src = fetchFromGitHub {
     repo = "Reversal-icon-theme";
@@ -25,25 +10,13 @@ stdenv.mkDerivation rec {
     sha256 = "15vml083kd40hzfb6s1f5xndwqz6ys58sg076cvpz9vsbxhwbjnl";
   };
 
-<<<<<<< HEAD
-<<<<<<< HEAD
-  nativeBuildInputs = [ gtk3 ];
-
-  buildInputs = [ gnome-themes-extra ];
-=======
-  buildInputs = [ gtk3 gnome-themes-extra gtk-engine-murrine bc ];
->>>>>>> 81ee8dca964 (reversal-icon-theme: fb6cb29 packaged by @ImExtends)
-=======
   nativeBuildInputs = [ gtk3 ];
 
   buildInputs = [ gnome-themes-extra ];
->>>>>>> 67ab5177fbf (reversal-icon-theme: gtk3 moved, bc opt-ed out.)
 
   patchPhase = ''patchShebangs install.sh'';
 
   installPhase = ''
-<<<<<<< HEAD
-<<<<<<< HEAD
     mkdir -p $out/share/icons
     ./install.sh --dest $out/share/icons
   '';
@@ -55,34 +28,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     maintainers = with maintainers; [ icy-thought ];
   };
-
-=======
-    mkdir -p $out/share/themes
-    ./install.sh --dest $out/share/themes
-=======
-    mkdir -p $out/share/icons
-    ./install.sh --dest $out/share/icons
->>>>>>> 910e16a6f9e (Fixed wrong installation directory + date.)
-  '';
-<<<<<<< HEAD
-<<<<<<< HEAD
-
->>>>>>> 81ee8dca964 (reversal-icon-theme: fb6cb29 packaged by @ImExtends)
-=======
-  
-=======
-
->>>>>>> 67ab5177fbf (reversal-icon-theme: gtk3 moved, bc opt-ed out.)
-  meta = with stdenv.lib; {
-    description = "Reversal icon theme";
-    homepage = "https://github.com/yeyushengfan258/Reversal-icon-theme";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ Icy-Thought ];
-  };
-<<<<<<< HEAD
->>>>>>> 62ba3936025 (Added meta)
-=======
-
->>>>>>> 67ab5177fbf (reversal-icon-theme: gtk3 moved, bc opt-ed out.)
 }

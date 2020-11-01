From: "Zeref" <zeref@Gilganix.localdomain>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] orchis-theme: init at 2020-10-25
Date: Sun, 01 Nov 2020 23:51:20 +0000
Message-ID: <102406.patch.0c7930e1b0d9@nixpkgs.nixlore.dev>
In-Reply-To: <102406@nixpkgs.nixlore.dev>
References: <102406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102406/commits/0c7930e1b0d90b5d096de7117e4cbe357d80dcf3
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/orchis-theme/default.nix | 38 -----------------------
 1 file changed, 38 deletions(-)

diff --git a/pkgs/data/themes/orchis-theme/default.nix b/pkgs/data/themes/orchis-theme/default.nix
index 8d712eb1ec89..617fa0931718 100644
--- a/pkgs/data/themes/orchis-theme/default.nix
+++ b/pkgs/data/themes/orchis-theme/default.nix
@@ -1,15 +1,7 @@
 { stdenv, fetchFromGitHub, gtk3, gnome-themes-extra, gtk-engine-murrine, bc }:
 stdenv.mkDerivation rec {
   pname = "orchis-theme";
-<<<<<<< HEAD
-<<<<<<< HEAD
   version = "unstable-2020-10-25";
-=======
-  version = "unstable";
->>>>>>> d6e57063ca5 (orchis-theme: latest commit packaged by @ImExtends)
-=======
-  version = "unstable-2020-10-25";
->>>>>>> 776f1ce64ef (Fixed missing date.)
 
   src = fetchFromGitHub {
     repo = "Orchis-theme";
@@ -18,21 +10,11 @@ stdenv.mkDerivation rec {
     sha256 = "1l3icm7z8rq962bp47kklgivi2hlxnmv99q06h0qz7nsp0jaimzi";
   };
 
-<<<<<<< HEAD
-<<<<<<< HEAD
-=======
->>>>>>> 6eef0e5e706 (orchis-theme: gtk3 moved to nativeBuildInputs.)
   nativeBuildInputs = [ gtk3 bc ];
 
   buildInputs = [ gnome-themes-extra ];
 
   propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-<<<<<<< HEAD
-=======
-  buildInputs = [ gtk3 gnome-themes-extra gtk-engine-murrine bc ];
->>>>>>> d6e57063ca5 (orchis-theme: latest commit packaged by @ImExtends)
-=======
->>>>>>> 6eef0e5e706 (orchis-theme: gtk3 moved to nativeBuildInputs.)
 
   patchPhase = ''patchShebangs install.sh'';
 
@@ -40,33 +22,13 @@ stdenv.mkDerivation rec {
     mkdir -p $out/share/themes
     ./install.sh --dest $out/share/themes
   '';
-<<<<<<< HEAD
-<<<<<<< HEAD
-<<<<<<< HEAD
-
-=======
     
->>>>>>> d157e6abf9e (Added meta.)
-=======
-
->>>>>>> 6eef0e5e706 (orchis-theme: gtk3 moved to nativeBuildInputs.)
   meta = with stdenv.lib; {
     description = "Orchis is a theme for GNOME/GTK based desktop environments";
     homepage = "https://github.com/vinceliuice/Orchis-theme";
     license = licenses.gpl3;
     platforms = platforms.linux;
-<<<<<<< HEAD
     maintainers = with maintainers; [ icy-ihought ];
   };
 
-=======
->>>>>>> d6e57063ca5 (orchis-theme: latest commit packaged by @ImExtends)
-=======
-    maintainers = with maintainers; [ Icy-Thought ];
-  };
-<<<<<<< HEAD
->>>>>>> d157e6abf9e (Added meta.)
-=======
-
->>>>>>> 6eef0e5e706 (orchis-theme: gtk3 moved to nativeBuildInputs.)
 }

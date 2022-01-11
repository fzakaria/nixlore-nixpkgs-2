From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] sierra-gtk-theme: be more specific with patchShebangs
Date: Tue, 11 Jan 2022 14:49:30 +0000
Message-ID: <154574.patch.ed64cf506259@nixpkgs.nixlore.dev>
In-Reply-To: <154574@nixpkgs.nixlore.dev>
References: <154574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154574/commits/ed64cf5062597dd500f0abb7825826ba3e445a61
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/sierra/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/themes/sierra/default.nix b/pkgs/data/themes/sierra/default.nix
index d7c512cde474..e87f64661419 100644
--- a/pkgs/data/themes/sierra/default.nix
+++ b/pkgs/data/themes/sierra/default.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    patchShebangs .
+    patchShebangs install.sh
 
     mkdir -p $out/share/themes
     name= ./install.sh --dest $out/share/themes \

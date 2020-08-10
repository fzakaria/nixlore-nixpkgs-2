From: "Sarunas Valaskevicius" <rakatan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openjdk14: add symlink for src.zip
Date: Mon, 10 Aug 2020 13:42:43 +0000
Message-ID: <95081.patch.64a39be321ec@nixpkgs.nixlore.dev>
In-Reply-To: <95081@nixpkgs.nixlore.dev>
References: <95081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95081/commits/64a39be321ec5180a1dbd6e73349c55cd6fc641e
X-GitHub-Login: svalaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/openjdk/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/openjdk/default.nix b/pkgs/development/compilers/openjdk/default.nix
index e51e55402675..3dd74f73a7ec 100644
--- a/pkgs/development/compilers/openjdk/default.nix
+++ b/pkgs/development/compilers/openjdk/default.nix
@@ -91,6 +91,7 @@ let
       mkdir -p $out/share
       ln -s $out/lib/openjdk/include $out/include
       ln -s $out/lib/openjdk/man $out/share/man
+      ln -s $out/lib/openjdk/lib/src.zip $out/lib/src.zip
 
       # jni.h expects jni_md.h to be in the header search path.
       ln -s $out/include/linux/*_md.h $out/include/

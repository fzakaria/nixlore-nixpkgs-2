From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcdio-paranoia: broaden platforms
Date: Sun, 05 Feb 2023 11:06:13 +0000
Message-ID: <214731.patch.bfd813b8eacc@nixpkgs.nixlore.dev>
In-Reply-To: <214731@nixpkgs.nixlore.dev>
References: <214731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214731/commits/bfd813b8eacc443d989ddf312d8f59de8122bfd0
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Description mentions being portable, and builds fine for FreeBSD and
NetBSD.
---
 pkgs/development/libraries/libcdio-paranoia/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libcdio-paranoia/default.nix b/pkgs/development/libraries/libcdio-paranoia/default.nix
index 36b591b0605b..bd39cfb71cb3 100644
--- a/pkgs/development/libraries/libcdio-paranoia/default.nix
+++ b/pkgs/development/libraries/libcdio-paranoia/default.nix
@@ -32,6 +32,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3;
     maintainers = [ ];
     mainProgram = "cd-paranoia";
-    platforms = platforms.linux ++ platforms.darwin;
+    platforms = platforms.unix;
   };
 }

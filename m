From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtoxcore: mark not broken on darwin
Date: Fri, 24 Mar 2023 10:12:27 +0000
Message-ID: <222875.patch.e37ab4441ef1@nixpkgs.nixlore.dev>
In-Reply-To: <222875@nixpkgs.nixlore.dev>
References: <222875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222875/commits/e37ab4441ef177d21a0c8f986dcbc0150ff4fd5f
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It just works.
---
 pkgs/development/libraries/libtoxcore/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/libtoxcore/default.nix b/pkgs/development/libraries/libtoxcore/default.nix
index 59bfabefce75..63e0dae08a3f 100644
--- a/pkgs/development/libraries/libtoxcore/default.nix
+++ b/pkgs/development/libraries/libtoxcore/default.nix
@@ -38,7 +38,6 @@ in stdenv.mkDerivation rec {
   # https://github.com/TokTok/c-toxcore/issues/2334
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "P2P FOSS instant messaging application aimed to replace Skype";
     homepage = "https://tox.chat";
     license = licenses.gpl3Plus;

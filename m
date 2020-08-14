From: "TheUserCreated" <47259856+TheUserCreated@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] papermc: 1.15.2r161 -> 1.16.2r141
Date: Fri, 14 Aug 2020 01:20:32 +0000
Message-ID: <95386.patch.519e27ec5a93@nixpkgs.nixlore.dev>
In-Reply-To: <95386@nixpkgs.nixlore.dev>
References: <95386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95386/commits/519e27ec5a93ed7406c41f15efd9dbb4f5c25e52
X-GitHub-Login: TheUserCreated
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/papermc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/papermc/default.nix b/pkgs/games/papermc/default.nix
index a201e9c9592c..c0446c4fa5b7 100644
--- a/pkgs/games/papermc/default.nix
+++ b/pkgs/games/papermc/default.nix
@@ -1,10 +1,10 @@
 { stdenv, fetchurl, jre }:
 let
-  mcVersion = "1.16.1";
-  buildNum = "135";
+  mcVersion = "1.16.2";
+  buildNum = "141";
   jar = fetchurl {
     url = "https://papermc.io/api/v1/paper/${mcVersion}/${buildNum}/download";
-    sha256 = "0vh7bqvbfjmb3d1di2i3rx82fjh1mdnisqfxizamzaqq90ffh6rx";
+    sha256 = "1qhhnaysw9r73fpvj9qcmjah722a6a4s6g4cblna56n1hpz4lw1s";
   };
 in stdenv.mkDerivation {
   pname = "papermc";

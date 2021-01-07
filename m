From: "Andy Tockman" <andy@tck.mn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunvox: 1.9.5d -> 1.9.6c
Date: Thu, 07 Jan 2021 03:07:55 +0000
Message-ID: <108634.patch.297c5b3ecded@nixpkgs.nixlore.dev>
In-Reply-To: <108634@nixpkgs.nixlore.dev>
References: <108634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108634/commits/297c5b3ecdedda4565328ce367a73c347b30eb9b
X-GitHub-Login: tckmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current derivation is broken because sunvox doesn't host old
versions of their software on their website.
---
 pkgs/applications/audio/sunvox/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/sunvox/default.nix b/pkgs/applications/audio/sunvox/default.nix
index 2cd48806f7d0..1b3b476d7037 100644
--- a/pkgs/applications/audio/sunvox/default.nix
+++ b/pkgs/applications/audio/sunvox/default.nix
@@ -13,11 +13,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "SunVox";
-  version = "1.9.5d";
+  version = "1.9.6c";
 
   src = fetchurl {
     url = "http://www.warmplace.ru/soft/sunvox/sunvox-${version}.zip";
-    sha256 = "04f7psm0lvc09nw7d2wp0sncf37bym2v7hhxp4v8c8gdgayj7k8m";
+    sha256 = "0lqzr68n2c6aifw2vbyars91wn1chmgb9xfdk463g4vjqiava3ih";
   };
 
   buildInputs = [ unzip ];

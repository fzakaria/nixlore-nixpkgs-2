From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] mesa: 21.0.0-rc3 -> 21.0.0-rc4
Date: Wed, 13 Jan 2021 21:12:37 +0000
Message-ID: <109319.patch.370a1c082d26@nixpkgs.nixlore.dev>
In-Reply-To: <109319@nixpkgs.nixlore.dev>
References: <109319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109319/commits/370a1c082d265cf97c161e75f70a335340d4b2bf
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 6554acfc4fc8..394c214d12ff 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -32,7 +32,7 @@ with lib;
 let
   # Release calendar: https://www.mesa3d.org/release-calendar.html
   # Release frequency: https://www.mesa3d.org/releasing.html#schedule
-  version = "21.0.0-rc3";
+  version = "21.0.0-rc4";
   branch  = versions.major version;
 in
 
@@ -47,7 +47,7 @@ stdenv.mkDerivation {
       "ftp://ftp.freedesktop.org/pub/mesa/${version}/mesa-${version}.tar.xz"
       "ftp://ftp.freedesktop.org/pub/mesa/older-versions/${branch}.x/${version}/mesa-${version}.tar.xz"
     ];
-    sha256 = "0qlz2l1irj2fpd7hh6yjzkh52ay00xqrbawp6425sqy3khdl8c5b";
+    sha256 = "1j55pkiy7ga34zs1b450bvfmx0h9nzhr05azm69kijq27x32fcbx";
   };
 
   prePatch = "patchShebangs .";

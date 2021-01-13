From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] mesa: 21.0.0-rc2 -> 21.0.0-rc3
Date: Wed, 13 Jan 2021 21:12:36 +0000
Message-ID: <109319.patch.2fb2f8c270d6@nixpkgs.nixlore.dev>
In-Reply-To: <109319@nixpkgs.nixlore.dev>
References: <109319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109319/commits/2fb2f8c270d6c7f3c885f292825245b0b3840347
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 3cdd88e469b8..6554acfc4fc8 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -32,7 +32,7 @@ with lib;
 let
   # Release calendar: https://www.mesa3d.org/release-calendar.html
   # Release frequency: https://www.mesa3d.org/releasing.html#schedule
-  version = "21.0.0-rc2";
+  version = "21.0.0-rc3";
   branch  = versions.major version;
 in
 
@@ -47,7 +47,7 @@ stdenv.mkDerivation {
       "ftp://ftp.freedesktop.org/pub/mesa/${version}/mesa-${version}.tar.xz"
       "ftp://ftp.freedesktop.org/pub/mesa/older-versions/${branch}.x/${version}/mesa-${version}.tar.xz"
     ];
-    sha256 = "1srsffrph61xdzl8qvz296as1l59scwhk6zgppx9ai4qdcrnk85i";
+    sha256 = "0qlz2l1irj2fpd7hh6yjzkh52ay00xqrbawp6425sqy3khdl8c5b";
   };
 
   prePatch = "patchShebangs .";

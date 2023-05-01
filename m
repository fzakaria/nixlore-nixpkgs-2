From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nrfconnect: 3.11.1 -> 4.0.1
Date: Mon, 01 May 2023 14:10:49 +0000
Message-ID: <229299.patch.b06519dda999@nixpkgs.nixlore.dev>
In-Reply-To: <229299@nixpkgs.nixlore.dev>
References: <229299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229299/commits/b06519dda9991f78ffb3f5ca1c0bfc04bc273e7f
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/bluetooth/nrfconnect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/bluetooth/nrfconnect/default.nix b/pkgs/tools/bluetooth/nrfconnect/default.nix
index fe76a086284d..8a89f5fc840f 100644
--- a/pkgs/tools/bluetooth/nrfconnect/default.nix
+++ b/pkgs/tools/bluetooth/nrfconnect/default.nix
@@ -6,11 +6,11 @@
 
 let
   pname = "nrfconnect";
-  version = "3.11.1";
+  version = "4.0.1";
 
   src = fetchurl {
     url = "https://nsscprodmedia.blob.core.windows.net/prod/software-and-other-downloads/desktop-software/nrf-connect-for-desktop/${lib.versions.major version}-${lib.versions.minor version}-${lib.versions.patch version}/nrfconnect-${version}-x86_64.appimage";
-    sha256 = "sha256-Q6QAFqTCFEcZBIlH9KaO4oAYiwCExvJ3h1PBtlGbhhA=";
+    sha256 = "sha256-Mh4DrXn3DS5qOz3109lmXyFn28WenG6ZSvqFnUuc+rw=";
     name = "${pname}-${version}.AppImage";
   };
 

From: =?utf-8?q?Jalil_David_Salam=C3=A9_Messina?= <jalil.salame@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ferdium: 6.2.6 -> 6.3.0
Date: Sat, 03 Jun 2023 19:58:57 +0000
Message-ID: <235824.patch.b8c7d0de3107@nixpkgs.nixlore.dev>
In-Reply-To: <235824@nixpkgs.nixlore.dev>
References: <235824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235824/commits/b8c7d0de3107d8f7e4db4d70ff8d220d94da1ebe
X-GitHub-Login: jalil-salame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump Ferdium version from 6.2.6 -> 6.3.0 (skipping 6.2.7)

Changelog (6.3.0): https://github.com/ferdium/ferdium-app/releases/tag/v6.3.0
Changelog (6.2.7): https://github.com/ferdium/ferdium-app/releases/tag/v6.2.7
---
 .../networking/instant-messengers/ferdium/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/ferdium/default.nix b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
index 0ff76e418862..c68dae7edaa8 100644
--- a/pkgs/applications/networking/instant-messengers/ferdium/default.nix
+++ b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
@@ -3,10 +3,10 @@
 mkFranzDerivation rec {
   pname = "ferdium";
   name = "Ferdium";
-  version = "6.2.6";
+  version = "6.3.0";
   src = fetchurl {
     url = "https://github.com/ferdium/ferdium-app/releases/download/v${version}/Ferdium-linux-${version}-amd64.deb";
-    sha256 = "sha256-jG3NdolWqQzj/62jYwnqJHz5uT6QIuOkrpL/FcLl56k=";
+    sha256 = "sha256-3i3cEGwUXNITABJRXV+xQ2knYjuG1F818EvhLBrVep8=";
   };
 
   extraBuildInputs = [ xorg.libxshmfence ];

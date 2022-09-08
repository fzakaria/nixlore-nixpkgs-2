From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_065/100]_libpanel:_1.0.alpha_=E2=86=92_1.0.alpha1?=
Date: Thu, 08 Sep 2022 00:04:58 +0000
Message-ID: <190218.patch.649c50992cf2@nixpkgs.nixlore.dev>
In-Reply-To: <190218@nixpkgs.nixlore.dev>
References: <190218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190218/commits/649c50992cf290e10b18296c60c487a79456537e
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libpanel/-/compare/1.0.alpha...1.0.alpha1

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/development/libraries/libpanel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libpanel/default.nix b/pkgs/development/libraries/libpanel/default.nix
index 492aebe98675..7f4eb338cb90 100644
--- a/pkgs/development/libraries/libpanel/default.nix
+++ b/pkgs/development/libraries/libpanel/default.nix
@@ -14,14 +14,14 @@
 
 stdenv.mkDerivation rec {
   pname = "libpanel";
-  version = "1.0.alpha";
+  version = "1.0.alpha1";
 
   outputs = [ "out" "dev" ];
   outputBin = "dev";
 
   src = fetchurl {
     url = "mirror://gnome/sources/libpanel/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "Nws5v1RMZf9zKSeBft4zfLihWqNtcIHNuRtZPAQNMZU=";
+    sha256 = "YQPbnwqrFTdmCdYUByH21q7yiWSkKVsINyX/Wey5cxk=";
   };
 
   nativeBuildInputs = [

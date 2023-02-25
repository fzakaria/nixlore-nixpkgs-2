From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_096/100]_baobab:_44.beta_=E2=86=92_44.rc?=
Date: Sat, 25 Feb 2023 02:58:56 +0000
Message-ID: <218143.patch.9795950fbb25@nixpkgs.nixlore.dev>
In-Reply-To: <218143@nixpkgs.nixlore.dev>
References: <218143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218143/commits/9795950fbb25bcde0dabee93bfdbf04178edfeea
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/baobab/-/compare/44.beta...44.rc

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/desktops/gnome/core/baobab/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/core/baobab/default.nix b/pkgs/desktops/gnome/core/baobab/default.nix
index 400d8ed33bb9..bb1f9db48216 100644
--- a/pkgs/desktops/gnome/core/baobab/default.nix
+++ b/pkgs/desktops/gnome/core/baobab/default.nix
@@ -18,11 +18,11 @@
 
 stdenv.mkDerivation rec {
   pname = "baobab";
-  version = "44.beta";
+  version = "44.rc";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    sha256 = "p12ey7F5DTPoOsEhM00eORMoeySjZOh32QQYQKkHrpE=";
+    sha256 = "OWQcMnSsyh+htFhsImSWKQFAd8n1J6ib9W8s3nHZUEM=";
   };
 
   nativeBuildInputs = [

From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] gdk-pixbuf: remove obsolete gobject-introspection from buildInputs
Date: Tue, 03 Jan 2023 22:57:11 +0000
Message-ID: <208945.patch.3d881c458380@nixpkgs.nixlore.dev>
In-Reply-To: <208945@nixpkgs.nixlore.dev>
References: <208945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208945/commits/3d881c4583803497c50fe8068d908409b380216e
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #200337, it is propagated from nativeBuildInputs.
---
 pkgs/development/libraries/gdk-pixbuf/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
index 87d3285e64bc..5e44d2221f2a 100644
--- a/pkgs/development/libraries/gdk-pixbuf/default.nix
+++ b/pkgs/development/libraries/gdk-pixbuf/default.nix
@@ -62,8 +62,6 @@ stdenv.mkDerivation rec {
     fixDarwinDylibNames
   ];
 
-  buildInputs = [ gobject-introspection ];
-
   propagatedBuildInputs = [
     glib
     libtiff

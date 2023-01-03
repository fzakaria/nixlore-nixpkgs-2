From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] gtk3: remove obsolete gobject-introspection from buildInputs
Date: Tue, 03 Jan 2023 22:57:15 +0000
Message-ID: <208945.patch.0b6efcaa9bf6@nixpkgs.nixlore.dev>
In-Reply-To: <208945@nixpkgs.nixlore.dev>
References: <208945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208945/commits/0b6efcaa9bf65e9a46544bd1c78b45db940befdb
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #200337, it is propagated from nativeBuildInputs.
---
 pkgs/development/libraries/gtk/3.x.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index 282486dc88d5..36faf7f13a42 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -121,7 +121,6 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    gobject-introspection
     libxkbcommon
     (libepoxy.override { inherit x11Support; })
     isocodes

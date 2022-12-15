From: =?utf-8?q?Mustafa_=C3=87al=C4=B1=C5=9Fkan?= <muscaln@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/24] xfce.libxfce4util: 4.16.0 -> 4.18.0
Date: Thu, 15 Dec 2022 17:45:52 +0000
Message-ID: <206282.patch.1f56c74b7878@nixpkgs.nixlore.dev>
In-Reply-To: <206282@nixpkgs.nixlore.dev>
References: <206282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206282/commits/1f56c74b7878ee5bf29929e0e53b6ab36c0c6b3b
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/core/libxfce4util/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/xfce/core/libxfce4util/default.nix b/pkgs/desktops/xfce/core/libxfce4util/default.nix
index 4262a0393035..a2bdee37eb69 100644
--- a/pkgs/desktops/xfce/core/libxfce4util/default.nix
+++ b/pkgs/desktops/xfce/core/libxfce4util/default.nix
@@ -3,9 +3,9 @@
 mkXfceDerivation {
   category = "xfce";
   pname = "libxfce4util";
-  version = "4.16.0";
+  version = "4.18.0";
 
-  sha256 = "sha256-q2vH4k1OiergjITOaA9+m92C3Q/sbPoKVrAFxG60Gtw=";
+  sha256 = "sha256-m4O/vTFqzkF6rzyGVw8xdwcX7S/SyOSJo8aCZjniXAw=";
 
   nativeBuildInputs = [ gobject-introspection vala ];
 

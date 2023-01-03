From: "Ian McFarlane" <i.mcfarlane2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] rose-pine-gtk: remove reference to nonexistent variable variant
Date: Tue, 03 Jan 2023 17:54:17 +0000
Message-ID: <208903.patch.b92f2042a008@nixpkgs.nixlore.dev>
In-Reply-To: <208903@nixpkgs.nixlore.dev>
References: <208903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208903/commits/b92f2042a008218f614b4910dbaa9d700bd45da8
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/themes/rose-pine-gtk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/themes/rose-pine-gtk/default.nix b/pkgs/data/themes/rose-pine-gtk/default.nix
index 8398373756f8..707b05fd8e2a 100644
--- a/pkgs/data/themes/rose-pine-gtk/default.nix
+++ b/pkgs/data/themes/rose-pine-gtk/default.nix
@@ -7,7 +7,7 @@
   gtk_engines,
 }:
 stdenv.mkDerivation rec {
-  pname = "rose-pine-${variant}-gtk-theme";
+  pname = "rose-pine-gtk-theme";
   version = "unstable-2022-09-01";
 
   src = fetchFromGitHub {

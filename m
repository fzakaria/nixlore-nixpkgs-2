From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages_latest.evdi: unstable-20200416 -> unstable-20201214
Date: Sun, 20 Dec 2020 19:23:48 +0000
Message-ID: <107276.patch.9743bb852e48@nixpkgs.nixlore.dev>
In-Reply-To: <107276@nixpkgs.nixlore.dev>
References: <107276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107276/commits/9743bb852e48cc47deb5a6ccbd63c9486e5533c3
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently fails to build with kernel >= 5.9, and has been marked as
broken on 20.09 in 4e5e46061e5ea38beb08446ee0779e6fc7b16fe7.
---
 pkgs/os-specific/linux/evdi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
index 119ba22ca264..383f803a6eea 100644
--- a/pkgs/os-specific/linux/evdi/default.nix
+++ b/pkgs/os-specific/linux/evdi/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "evdi";
-  version = "unstable-20200416";
+  version = "unstable-20201214";
 
   src = fetchFromGitHub {
     owner = "DisplayLink";
     repo = pname;
-    rev = "dc595db636845aef39490496bc075f6bf067106c";
-    sha256 = "1yrny6jj9403z0rxbd3nxf49xc4w0rfpl7xsq03pq32pb3vlbqw7";
+    rev = "f479047f7fd147ba9842cee93eb7579d72587a0c";
+    sha256 = "0lrv3s6mbrpc4l16byvzjqx9i49yqy4nj2xngx8wd89kgz16vg6i";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;

From: "Raimon Grau" <raimonster@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oil: 0.8.pre4 -> 0.8.pre6
Date: Thu, 18 Jun 2020 20:16:25 +0000
Message-ID: <91061.patch.69199b0b2103@nixpkgs.nixlore.dev>
In-Reply-To: <91061@nixpkgs.nixlore.dev>
References: <91061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91061/commits/69199b0b210343be5273dbb7186ab6d109c096fe
X-GitHub-Login: kidd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/oil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/oil/default.nix b/pkgs/shells/oil/default.nix
index 019a66c77eb7..bce76b4cc825 100644
--- a/pkgs/shells/oil/default.nix
+++ b/pkgs/shells/oil/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "oil";
-  version = "0.8.pre4";
+  version = "0.8.pre6";
 
   src = fetchurl {
     url = "https://www.oilshell.org/download/oil-${version}.tar.xz";
-    sha256 = "07kj86hrvlz9f1gh3qv4hdaz3qnb4a2qf0dnxhd2r0qilrkjanxh";
+    sha256 = "1gbc74in78lbkciz7wzjplrm185wn6fz57n66xmazayivqmpvgfm";
   };
 
   postPatch = ''

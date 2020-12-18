From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Revert "cinnamon.cinnamon-desktop: 4.6.4 -> 4.8.0"
Date: Fri, 18 Dec 2020 06:52:49 +0000
Message-ID: <107135.patch.19894afe1914@nixpkgs.nixlore.dev>
In-Reply-To: <107135@nixpkgs.nixlore.dev>
References: <107135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107135/commits/19894afe1914e9fe75e46df680f1da64ba48d8ae
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 50b6c206c3333cc29051b85ad0a2d66aa4979f8c.
---
 pkgs/desktops/cinnamon/cinnamon-desktop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix b/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
index 00ea002f746b..71eb54ea2023 100644
--- a/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
+++ b/pkgs/desktops/cinnamon/cinnamon-desktop/default.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation rec {
   pname = "cinnamon-desktop";
-  version = "4.8.0";
+  version = "4.6.4";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = pname;
     rev = version;
-    sha256 = "1369iig7w0x45sr9yd4a5xxqrwsfwq90hlnknarhz62h5hpykjwi";
+    sha256 = "08z5hgc6dwdp9fczm75axwh8q9665iz4y2lxp92xp62r3k0v9fvd";
   };
 
   outputs = [ "out" "dev" ];

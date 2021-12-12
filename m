From: "Viacheslav Lotsmanov" <lotsmanov89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psi-plus: add WebP support
Date: Sun, 12 Dec 2021 14:48:37 +0000
Message-ID: <150435.patch.397bcbe410d3@nixpkgs.nixlore.dev>
In-Reply-To: <150435@nixpkgs.nixlore.dev>
References: <150435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150435/commits/397bcbe410d38de14056f151f2e21e83beb5e8bb
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add “qtimageformats” dependency that provides “libqwebp.so”.
---
 .../networking/instant-messengers/psi-plus/default.nix          | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
index 5344e5204801..c80757384109 100644
--- a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
+++ b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
@@ -4,6 +4,7 @@
 , cmake
 , qtbase
 , qtmultimedia
+, qtimageformats
 , qtx11extras
 , qttools
 , libidn
@@ -67,6 +68,7 @@ mkDerivation rec {
   buildInputs = [
     qtbase
     qtmultimedia
+    qtimageformats
     qtx11extras
     libidn
     qca-qt5

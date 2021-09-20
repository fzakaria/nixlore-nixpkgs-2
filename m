From: "Trolli Schmittlauch" <t.schmittlauch+nixos@orlives.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cawbird: 1.4.1 -> 1.4.2
Date: Mon, 20 Sep 2021 00:20:25 +0000
Message-ID: <138593.patch.8f5774b774e4@nixpkgs.nixlore.dev>
In-Reply-To: <138593@nixpkgs.nixlore.dev>
References: <138593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138593/commits/8f5774b774e44bb01d342f69965432b3ec263dc1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maintenance and bugfix release, see upstream changelog https://github.com/IBBoard/cawbird/releases/tag/v1.4.2

(cherry picked from commit 1e7edcb21f13bfb959cf7fd0d41d52fdb9931164)
---
 pkgs/applications/networking/cawbird/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cawbird/default.nix b/pkgs/applications/networking/cawbird/default.nix
index 517bd1e01cc5..08f554503748 100644
--- a/pkgs/applications/networking/cawbird/default.nix
+++ b/pkgs/applications/networking/cawbird/default.nix
@@ -23,14 +23,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "1.4.1";
+  version = "1.4.2";
   pname = "cawbird";
 
   src = fetchFromGitHub {
     owner = "IBBoard";
     repo = "cawbird";
     rev = "v${version}";
-    sha256 = "0lmrgcj1ky1vhzynl36k6ba3ws089x4qdrnkjk3lbr334kicx9na";
+    sha256 = "17575cp5qcgsqf37y3xqg3vr6l2j8bbbkmy2c1l185rxghfacida";
   };
 
   nativeBuildInputs = [

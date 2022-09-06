From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] owncloud-client: 2.11.0.8354 -> 2.11.1.8438
Date: Tue, 06 Sep 2022 01:42:08 +0000
Message-ID: <189941.patch.d152335460e2@nixpkgs.nixlore.dev>
In-Reply-To: <189941@nixpkgs.nixlore.dev>
References: <189941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189941/commits/d152335460e288768125b7b454927aeea95d70bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/owncloud-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/owncloud-client/default.nix b/pkgs/applications/networking/owncloud-client/default.nix
index 16abab431bd3..b095d7c85309 100644
--- a/pkgs/applications/networking/owncloud-client/default.nix
+++ b/pkgs/applications/networking/owncloud-client/default.nix
@@ -2,11 +2,11 @@
 
 mkDerivation rec {
   pname = "owncloud-client";
-  version = "2.11.0.8354";
+  version = "2.11.1.8438";
 
   src = fetchurl {
     url = "https://download.owncloud.com/desktop/ownCloud/stable/${version}/source/ownCloud-${version}.tar.xz";
-    sha256 = "sha256-YraWvGgeF5b1+3i5Jlk+bwvAULr7KFOSX8y0ZoPpljI=";
+    sha256 = "sha256-hKIvF6W0S9rayx4jZ46n9sHrTIF2ddjcFkFuFy4BlNc=";
   };
 
   nativeBuildInputs = [ pkg-config cmake extra-cmake-modules ];

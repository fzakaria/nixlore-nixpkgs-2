From: "Noah Fontes" <noah@noahfontes.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] p4v: 2021.3.2186916 -> 2022.2.2336701
Date: Tue, 06 Sep 2022 23:15:42 +0000
Message-ID: <190073.patch.a8cf5d349704@nixpkgs.nixlore.dev>
In-Reply-To: <190073@nixpkgs.nixlore.dev>
References: <190073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190073/commits/a8cf5d34970470bed49a336628c77a122cd4dc3b
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/p4v/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/version-management/p4v/default.nix b/pkgs/applications/version-management/p4v/default.nix
index 9c804a7459b4..b3b9bd77052a 100644
--- a/pkgs/applications/version-management/p4v/default.nix
+++ b/pkgs/applications/version-management/p4v/default.nix
@@ -28,11 +28,11 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "p4v";
-  version = "2021.3.2186916";
+  version = "2022.2.2336701";
 
   src = fetchurl {
-    url = "http://web.archive.org/web/20211118024745/https://cdist2.perforce.com/perforce/r21.3/bin.linux26x86_64/p4v.tgz";
-    sha256 = "1zldg21xq4srww9pcfbv3p8320ghjnh333pz5r70z1gwbq4vf3jq";
+    url = "https://web.archive.org/web/20220902181457/https://ftp.perforce.com/perforce/r22.2/bin.linux26x86_64/p4v.tgz";
+    sha256 = "8fdade4aafe25f568a61cfd80823aa90599c2a404b7c6b4a0862c84b07a9f8d2";
   };
 
   dontBuild = true;

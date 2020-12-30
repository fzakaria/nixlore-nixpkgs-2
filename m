From: "Pontus Stenetorp" <pontus@stenetorp.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fdm: 1.9.0.20170124 -> 2.0
Date: Wed, 30 Dec 2020 07:05:09 +0000
Message-ID: <107945.patch.3fa4f4718f63@nixpkgs.nixlore.dev>
In-Reply-To: <107945@nixpkgs.nixlore.dev>
References: <107945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107945/commits/3fa4f4718f6310a32a96bf2f0db141ad850d3efc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/fdm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/fdm/default.nix b/pkgs/tools/networking/fdm/default.nix
index f83b2fb2fe29..1c3d69f9cb48 100644
--- a/pkgs/tools/networking/fdm/default.nix
+++ b/pkgs/tools/networking/fdm/default.nix
@@ -3,7 +3,7 @@
 let
 
   baseName = "fdm";
-  version = "1.9.0.20170124";
+  version = "2.0";
 
 in
 
@@ -13,8 +13,8 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "nicm";
     repo = baseName;
-    rev = "cae4ea37b6b296d1b2e48f62934ea3a7f6085e33";
-    sha256 = "048191wdv1yprwinipmx2152gvd2iq1ssv7xfb1bzh6zirh1ya3n";
+    rev = "370b04f165b0bb2989be378bb7e66b14f042d3f9";
+    sha256 = "0j2n271ni5wslgjq1f4zgz1nsvqjf895dxy3ij5c904bbp8ckcwq";
   };
 
   nativeBuildInputs = [ autoreconfHook ];

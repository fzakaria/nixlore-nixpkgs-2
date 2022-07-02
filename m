From: "Jiajie Chen" <c@jia.je>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openconnect: 8.20 -> 9.01
Date: Sat, 02 Jul 2022 04:20:45 +0000
Message-ID: <179859.patch.bf1904c305d6@nixpkgs.nixlore.dev>
In-Reply-To: <179859@nixpkgs.nixlore.dev>
References: <179859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179859/commits/bf1904c305d6471ed2840bcbc00798a845f13f8a
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/openconnect/openconnect/-/tags/v9.01
---
 pkgs/tools/networking/openconnect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
index b561d8cf43df..e0e0b6078f73 100644
--- a/pkgs/tools/networking/openconnect/default.nix
+++ b/pkgs/tools/networking/openconnect/default.nix
@@ -5,10 +5,10 @@ let
   };
 in rec {
   openconnect = common rec {
-    version = "8.20";
+    version = "9.01";
     src = fetchurl {
       url = "ftp://ftp.infradead.org/pub/openconnect/openconnect-${version}.tar.gz";
-      sha256 = "sha256-wUUjhMb3lrruRdTpGa4b/CgdbIiGLh9kaizFE/xE5Ys=";
+      sha256 = "sha256-s9f6+DDpeTKZ1qQegdhM1KPieJwUjJ5ZjkWFAQCQ5Mc=";
     };
   };
 

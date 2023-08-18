From: =?utf-8?q?Albin_Otterh=C3=A4ll?= <dev@a12l.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oil: 0.16.0 -> 0.17.0
Date: Fri, 18 Aug 2023 11:39:43 +0000
Message-ID: <249938.patch.85231259f0a6@nixpkgs.nixlore.dev>
In-Reply-To: <249938@nixpkgs.nixlore.dev>
References: <249938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249938/commits/85231259f0a6d88f654973a201cbfbc888f965a7
X-GitHub-Login: a12l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/oil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/oil/default.nix b/pkgs/shells/oil/default.nix
index ebe292d85092..1fe9fe7f664f 100644
--- a/pkgs/shells/oil/default.nix
+++ b/pkgs/shells/oil/default.nix
@@ -7,11 +7,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "oil";
-  version = "0.16.0";
+  version = "0.17.0";
 
   src = fetchurl {
     url = "https://www.oilshell.org/download/oil-${version}.tar.xz";
-    hash = "sha256-cRHIqFcdGm0dYgExvGfzd92P5iJO2+/ySeHV1o8d1WY=";
+    hash = "sha256-H7oWI3+660MhMdDTTPX11/YalnItzhxfdBrtwKR8xrM=";
   };
 
   postPatch = ''

From: "Daniel Hutzley" <endergeryt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ckan: 1.30.0 -> 1.30.4
Date: Fri, 25 Jun 2021 23:33:17 +0000
Message-ID: <128152.patch.8c7fb8564df4@nixpkgs.nixlore.dev>
In-Reply-To: <128152@nixpkgs.nixlore.dev>
References: <128152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128152/commits/8c7fb8564df4cbfb7db4b58f797bcdbe50217325
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/ckan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/ckan/default.nix b/pkgs/games/ckan/default.nix
index 9f25a1d50afa..3649369aeaad 100644
--- a/pkgs/games/ckan/default.nix
+++ b/pkgs/games/ckan/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "ckan";
-  version = "1.30.0";
+  version = "1.30.4";
 
   src = fetchurl {
     url = "https://github.com/KSP-CKAN/CKAN/releases/download/v${version}/ckan.exe";
-    sha256 = "sha256-wih5NRzeOy4WMXQ3yV9W/m2x7B2C5T0F78TbpsngigQ=";
+    sha256 = "sha256-IgPqUEDpaIuGoaGoH2GCEzh3KxF3pkJC3VjTYXwSiQE=";
   };
 
   dontUnpack = true;

From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/package-management/home-manager/default.nix
Date: Wed, 29 Sep 2021 23:57:47 +0000
Message-ID: <139980.patch.fa8cf43bec0a@nixpkgs.nixlore.dev>
In-Reply-To: <139980@nixpkgs.nixlore.dev>
References: <139980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139980/commits/fa8cf43bec0a12c7b15c425d81b9a938c42e0d10
X-GitHub-Login: ifd3f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/home-manager/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/package-management/home-manager/default.nix b/pkgs/tools/package-management/home-manager/default.nix
index 6ea41f68d9f1..adcfd7ee9da3 100644
--- a/pkgs/tools/package-management/home-manager/default.nix
+++ b/pkgs/tools/package-management/home-manager/default.nix
@@ -4,7 +4,6 @@
 { bash, coreutils, findutils, gnused, less, lib, stdenv, makeWrapper, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
-
   pname = "home-manager";
   version = "2021-09-13";
 

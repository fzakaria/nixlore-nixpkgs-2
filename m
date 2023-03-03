From: "jan.dworak" <jan.dworak.ctr@sabre.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-serve: 0.2-e4675e3 -> nix-serve-0.2-7089565 Old version doesn't serve packages anymore
Date: Fri, 03 Mar 2023 10:49:07 +0000
Message-ID: <219337.patch.fe02b5af226c@nixpkgs.nixlore.dev>
In-Reply-To: <219337@nixpkgs.nixlore.dev>
References: <219337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219337/commits/fe02b5af226c84d29e9e6c3d0b6bfd62f67876e9
X-GitHub-Login: lord-d5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix-serve/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix-serve/default.nix b/pkgs/tools/package-management/nix-serve/default.nix
index 20f374b8d108..8f89d6cb00a1 100644
--- a/pkgs/tools/package-management/nix-serve/default.nix
+++ b/pkgs/tools/package-management/nix-serve/default.nix
@@ -9,8 +9,8 @@
 }:
 
 let
-  rev = "e4675e38ab54942e351c7686e40fabec822120b9";
-  sha256 = "1wm24p6pkxl1d7hrvf4ph6mwzawvqi22c60z9xzndn5xfyr4v0yr";
+  rev = "7089565e260267c9c234a81292c841958737cef6";
+  sha256 = "/nf09eM2vey9GrAXoqagccJrBo/fGyVKP7oNSxPqwdo=";
 in
 
 stdenv.mkDerivation {

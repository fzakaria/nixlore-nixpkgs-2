From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pagmo2: 2.18.0 -> 2.19.0
Date: Sun, 21 May 2023 01:38:32 +0000
Message-ID: <233128.patch.f9a4dd6bd17e@nixpkgs.nixlore.dev>
In-Reply-To: <233128@nixpkgs.nixlore.dev>
References: <233128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233128/commits/f9a4dd6bd17e7daf9657de973a8cc19a101bc6a1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/esa/pagmo2/blob/master/doc/sphinx/changelog.rst#2190-2023-01-21
https://github.com/esa/pagmo2/compare/v2.18.0...v2.19.0
---
 pkgs/development/libraries/pagmo2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pagmo2/default.nix b/pkgs/development/libraries/pagmo2/default.nix
index 7e30b0593b21..4bbf6f77288f 100644
--- a/pkgs/development/libraries/pagmo2/default.nix
+++ b/pkgs/development/libraries/pagmo2/default.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pagmo2";
-  version = "2.18.0";
+  version = "2.19.0";
 
   src = fetchFromGitHub {
      owner = "esa";
      repo = "pagmo2";
      rev = "v${version}";
-     sha256 = "0rd8scs4hj6qd8ylmn5hafncml2vr4fvcgm3agz3jrvmnc7hadrj";
+     sha256 = "sha256-z5kg2xKZ666EPK844yp+hi4iGisaIPme9xNdzsAEEjw=";
   };
 
   nativeBuildInputs = [ cmake ];

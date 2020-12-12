From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-gmmlib: remove myself as maintainer
Date: Sat, 12 Dec 2020 11:02:14 +0000
Message-ID: <106734.patch.76bab4e9a7da@nixpkgs.nixlore.dev>
In-Reply-To: <106734@nixpkgs.nixlore.dev>
References: <106734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106734/commits/76bab4e9a7da6cf11000bb897641abce364b4446
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently do not have any Intel GPUs hooked up to displays, so it is
hard to verify changes.
---
 pkgs/development/libraries/intel-gmmlib/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/intel-gmmlib/default.nix b/pkgs/development/libraries/intel-gmmlib/default.nix
index 8d9a323fa497..30d572853cfd 100644
--- a/pkgs/development/libraries/intel-gmmlib/default.nix
+++ b/pkgs/development/libraries/intel-gmmlib/default.nix
@@ -20,6 +20,5 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     description = "Intel Graphics Memory Management Library";
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ danieldk ];
   };
 }

From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/guile-modules/guile-gcrypt/default.nix
Date: Sat, 12 Jun 2021 04:56:17 +0000
Message-ID: <126645.patch.d6fcc1b806c3@nixpkgs.nixlore.dev>
In-Reply-To: <126645@nixpkgs.nixlore.dev>
References: <126645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126645/commits/d6fcc1b806c3661e7211e0381c90afebcca67d19
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/guile-modules/guile-gcrypt/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/guile-modules/guile-gcrypt/default.nix b/pkgs/development/guile-modules/guile-gcrypt/default.nix
index 37242b53d5a3..0a9e1de61265 100644
--- a/pkgs/development/guile-modules/guile-gcrypt/default.nix
+++ b/pkgs/development/guile-modules/guile-gcrypt/default.nix
@@ -12,10 +12,6 @@ stdenv.mkDerivation rec {
   pname = "guile-gcrypt";
   version = "0.2.1";
 
-  # src = fetchurl {
-  #   url = "https://notabug.org/cwebber/${pname}/archive/v${version}.tar.gz";
-  #   sha256 = "1qj1yw0kman984x584jjjxnjdhm0pwgp09iyn3b5rqajx7svpqcd";
-  # };
   src = fetchFromGitea {
     domain = "notabug.org";
     owner = "cwebber";

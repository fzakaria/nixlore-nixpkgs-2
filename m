From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] gap: remove explicit configreFlags
Date: Thu, 28 May 2020 14:13:03 +0000
Message-ID: <89111.patch.6579f814cfd2@nixpkgs.nixlore.dev>
In-Reply-To: <89111@nixpkgs.nixlore.dev>
References: <89111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89111/commits/6579f814cfd2bcaf277d33edab9b6ee7409bd82b
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

System gmp is now the default.
---
 pkgs/applications/science/math/gap/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
index a2432e9827c3..04a49becc973 100644
--- a/pkgs/applications/science/math/gap/default.nix
+++ b/pkgs/applications/science/math/gap/default.nix
@@ -73,8 +73,6 @@ stdenv.mkDerivation rec {
     patchShebangs .
   '';
 
-  configureFlags = [ "--with-gmp=system" ];
-
   buildInputs = [
     readline
     gmp

From: "Alberto Berti" <alberto@metapensiero.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/graphics/rawtherapee/default.nix
Date: Thu, 09 Feb 2023 14:44:00 +0000
Message-ID: <215516.patch.cfbf30d39ed0@nixpkgs.nixlore.dev>
In-Reply-To: <215516@nixpkgs.nixlore.dev>
References: <215516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215516/commits/cfbf30d39ed0c6626ebfca13f66eb6114e0776b2
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Atemu <atemu.main@gmail.com>
---
 pkgs/applications/graphics/rawtherapee/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/graphics/rawtherapee/default.nix b/pkgs/applications/graphics/rawtherapee/default.nix
index 2a3675f079ee..54558ffe1e7b 100644
--- a/pkgs/applications/graphics/rawtherapee/default.nix
+++ b/pkgs/applications/graphics/rawtherapee/default.nix
@@ -20,8 +20,6 @@ stdenv.mkDerivation rec {
   patches = lib.optionals stdenv.isDarwin [
     ./do-not-bundle.patch
   ];
-  # Disable upstream-enforced bundling on macOS.
-  ++ lib.optionals stdenv.isDarwin [ ./do-not-bundle.patch ];
 
   buildInputs = [
     pixman libpthreadstubs gtkmm3 libXau libXdmcp

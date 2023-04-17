From: "Philipp Mildenberger" <philipp@mildenberger.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] frei0r: cosmetics
Date: Mon, 17 Apr 2023 15:52:46 +0000
Message-ID: <226666.patch.32c0ee74f171@nixpkgs.nixlore.dev>
In-Reply-To: <226666@nixpkgs.nixlore.dev>
References: <226666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226666/commits/32c0ee74f171fa79bb1ab4cf61ea6aff04df196b
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/frei0r/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/frei0r/default.nix b/pkgs/development/libraries/frei0r/default.nix
index bce72f49c24b..dbf5b9c2373e 100644
--- a/pkgs/development/libraries/frei0r/default.nix
+++ b/pkgs/development/libraries/frei0r/default.nix
@@ -7,8 +7,8 @@
 , opencv
 , pcre
 , pkg-config
-, cudaSupport ? (config.cudaSupport or false)
-, cudaPackages ? { }
+, cudaSupport ? config.cudaSupport or false
+, cudaPackages
 }:
 
 stdenv.mkDerivation rec {

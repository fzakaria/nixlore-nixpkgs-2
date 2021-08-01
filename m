From: "Waldir Pimenta" <waldyrious@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix hash of libertinus 7.040 tarball
Date: Sun, 01 Aug 2021 10:19:03 +0000
Message-ID: <132297.patch.d87b85e8ac6d@nixpkgs.nixlore.dev>
In-Reply-To: <132297@nixpkgs.nixlore.dev>
References: <132297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132297/commits/d87b85e8ac6dcdc5e62dc497a07fa62370ab4adf
X-GitHub-Login: waldyrious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/data/fonts/libertinus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/libertinus/default.nix b/pkgs/data/fonts/libertinus/default.nix
index e36252890d91..8f58cb92baa4 100644
--- a/pkgs/data/fonts/libertinus/default.nix
+++ b/pkgs/data/fonts/libertinus/default.nix
@@ -5,7 +5,7 @@ let
 in fetchurl rec {
   name = "libertinus-${version}";
   url = "https://github.com/alerque/libertinus/releases/download/v${version}/Libertinus-${version}.tar.xz";
-  sha256 = "sha256-GT2kBfTCP1lf8SYG0z6iii/1482hx3uUNsPTCrM+DKQ=";
+  sha256 = "0z658r88p52dyrcslv0wlccw0sw7m5jz8nbqizv95nf7bfw96iyk";
 
   downloadToTemp = true;
   recursiveHash = true;

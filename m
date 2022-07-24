From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/libraries/opencolorio/default.nix
Date: Sun, 24 Jul 2022 12:43:45 +0000
Message-ID: <182695.patch.a91286dd664b@nixpkgs.nixlore.dev>
In-Reply-To: <182695@nixpkgs.nixlore.dev>
References: <182695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182695/commits/a91286dd664bffc98003ba3e61c2663f3ae65e50
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencolorio/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
index f4578dcb78b8..81ab688b6436 100644
--- a/pkgs/development/libraries/opencolorio/default.nix
+++ b/pkgs/development/libraries/opencolorio/default.nix
@@ -21,7 +21,8 @@
 , buildApps ? true # Utility applications
 , lcms2
 , openimageio2
-, openexr }:
+, openexr
+}:
 
 stdenv.mkDerivation rec {
   pname = "opencolorio";

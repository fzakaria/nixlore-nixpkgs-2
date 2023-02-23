From: "hx507" <72583014+hx507@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] p2pool: 2.7 -> 3.0
Date: Thu, 23 Feb 2023 06:56:14 +0000
Message-ID: <217805.patch.71f0f185066f@nixpkgs.nixlore.dev>
In-Reply-To: <217805@nixpkgs.nixlore.dev>
References: <217805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217805/commits/71f0f185066fb4c250559434aa5213c3879ef99d
X-GitHub-Login: hx507
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

p2pool version < 3.0 will be no longer be functional after March due to [planned hardfork](https://www.reddit.com/r/MoneroMining/comments/1095730/psa_p2pool_network_upgrade_aka_hardfork_on_march/).
---
 pkgs/applications/misc/p2pool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/p2pool/default.nix b/pkgs/applications/misc/p2pool/default.nix
index bce7760759df..2542709e5ac9 100644
--- a/pkgs/applications/misc/p2pool/default.nix
+++ b/pkgs/applications/misc/p2pool/default.nix
@@ -19,13 +19,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "p2pool";
-  version = "2.7";
+  version = "3.0";
 
   src = fetchFromGitHub {
     owner = "SChernykh";
     repo = "p2pool";
     rev = "v${version}";
-    sha256 = "sha256-j3SVwat/LGw/iGcyNn8acR29Ob/WXDKyeCfDTsH+gxA=";
+    sha256 = "sha256-gRbRUQCEnqKjSCgnrIsXbKoxiQIG6uYKifygWuZoTXw=";
     fetchSubmodules = true;
   };
 

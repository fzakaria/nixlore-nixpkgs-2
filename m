From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamenetworkingsockets: 1.3.0 -> 1.4.1
Date: Thu, 24 Mar 2022 00:26:50 +0000
Message-ID: <165535.patch.81a49a3f5c68@nixpkgs.nixlore.dev>
In-Reply-To: <165535@nixpkgs.nixlore.dev>
References: <165535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165535/commits/81a49a3f5c6857665d542c451f34a39dc81978ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gamenetworkingsockets/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gamenetworkingsockets/default.nix b/pkgs/development/libraries/gamenetworkingsockets/default.nix
index 8fcb5b2230e0..70dcd923e677 100644
--- a/pkgs/development/libraries/gamenetworkingsockets/default.nix
+++ b/pkgs/development/libraries/gamenetworkingsockets/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "GameNetworkingSockets";
-  version = "1.3.0";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "ValveSoftware";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1d3k1ciw8c8rznxsr4bfmw0f0srblpflv8xqavhcxx2zwvaya78c";
+    sha256 = "sha256-DV69JxYOyyhrJBNS9nikPJcD71HkyYrxZvX4fSsP5Ig=";
   };
 
   nativeBuildInputs = [ cmake ninja go ];

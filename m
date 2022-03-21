From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxcrypt: 4.4.18 -> 4.4.28
Date: Mon, 21 Mar 2022 11:40:35 +0000
Message-ID: <165099.patch.e3ccf7d41b71@nixpkgs.nixlore.dev>
In-Reply-To: <165099@nixpkgs.nixlore.dev>
References: <165099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165099/commits/e3ccf7d41b717d3439eb25cf1bc096645dd6e013
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxcrypt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
index 4df5bde22871..8bba9945abfe 100644
--- a/pkgs/development/libraries/libxcrypt/default.nix
+++ b/pkgs/development/libraries/libxcrypt/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libxcrypt";
-  version = "4.4.18";
+  version = "4.4.28";
 
   src = fetchFromGitHub {
     owner = "besser82";
     repo = "libxcrypt";
     rev = "v${version}";
-    sha256 = "4015bf1b3a2aab31da5a544424be36c1a0f0ffc1eaa219c0e7b048e4cdcbbfe1";
+    sha256 = "sha256-Ohf+RCOXnoCxAFnXXV9e2TCqpfZziQl+FGJTGDSQTF0=";
   };
 
   preConfigure = ''

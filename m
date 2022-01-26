From: "Ruben Fonseca" <fonseka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crun: 1.4.1 -> 1.4.2
Date: Wed, 26 Jan 2022 16:07:37 +0000
Message-ID: <156871.patch.b20b01964bf8@nixpkgs.nixlore.dev>
In-Reply-To: <156871@nixpkgs.nixlore.dev>
References: <156871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156871/commits/b20b01964bf81939505aed1b8edd980d900cfb51
X-GitHub-Login: rubenfonseca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/crun/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/crun/default.nix b/pkgs/applications/virtualization/crun/default.nix
index 2164f16bd3ec..7aba119d20d0 100644
--- a/pkgs/applications/virtualization/crun/default.nix
+++ b/pkgs/applications/virtualization/crun/default.nix
@@ -37,13 +37,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "crun";
-  version = "1.4.1";
+  version = "1.4.2";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = pname;
     rev = version;
-    sha256 = "sha256-j2+ga+jnKnjnFGmrOOym99keLALg7wR7Jk+jjesiMc4=";
+    sha256 = "sha256:0lixhh2fbj2246vgbz6bp36a9im16ihfknf9hz9vb9d0q0xlfsyc";
     fetchSubmodules = true;
   };
 

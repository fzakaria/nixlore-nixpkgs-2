From: "Ruben Fonseca" <fonseka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crun: 1.4.1 -> 1.4.2
Date: Wed, 26 Jan 2022 16:35:03 +0000
Message-ID: <156877.patch.62caaf1d5566@nixpkgs.nixlore.dev>
In-Reply-To: <156877@nixpkgs.nixlore.dev>
References: <156877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156877/commits/62caaf1d556687bd02ecc7346c4ee1a1f4a61581
X-GitHub-Login: rubenfonseca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/crun/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/crun/default.nix b/pkgs/applications/virtualization/crun/default.nix
index 2164f16bd3ec..4a2ec178be2e 100644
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
+    sha256 = "sha256-zGtHO8CgpbXTh8nZ6WA0ocakzLjL/PW2IULI5QSEPVI=";
     fetchSubmodules = true;
   };
 

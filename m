From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apt-offline: 1.8.1 -> 1.8.2
Date: Sun, 14 Jun 2020 08:50:44 +0000
Message-ID: <90298.patch.62f85fa13811@nixpkgs.nixlore.dev>
In-Reply-To: <90298@nixpkgs.nixlore.dev>
References: <90298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90298/commits/62f85fa13811f16800712a72c347da5d71c906ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/apt-offline/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/apt-offline/default.nix b/pkgs/tools/misc/apt-offline/default.nix
index 7e29c63347dd..825b8e1d90dd 100644
--- a/pkgs/tools/misc/apt-offline/default.nix
+++ b/pkgs/tools/misc/apt-offline/default.nix
@@ -1,14 +1,14 @@
 { stdenv, fetchFromGitHub, python3Packages }:
 
 python3Packages.buildPythonApplication rec {
-  version = "1.8.1";
+  version = "1.8.2";
   pname = "apt-offline";
 
   src = fetchFromGitHub {
     owner = "rickysarraf";
     repo = pname;
     rev = "v${version}";
-    sha256 = "0k79d1d8jiwg1s684r05njmk1dz8gsb8a9bl4agz7m31snc11j84";
+    sha256 = "1y9l4jwjk8qsh8x0kk0nqgk6mfsj7zp1gvapnm2bypywkwljbisz";
   };
 
   doCheck = false;

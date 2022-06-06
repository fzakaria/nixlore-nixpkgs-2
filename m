From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.evdi: v1.10.1 -> unstable-2022-04-28
Date: Mon, 06 Jun 2022 07:05:28 +0000
Message-ID: <176517.patch.9c41b4fcbb0f@nixpkgs.nixlore.dev>
In-Reply-To: <176517@nixpkgs.nixlore.dev>
References: <176517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176517/commits/9c41b4fcbb0fbb9b81db3b3c646da5c9d0245f00
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/evdi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/evdi/default.nix b/pkgs/os-specific/linux/evdi/default.nix
index 3c6207890e23..58cf6f77dce6 100644
--- a/pkgs/os-specific/linux/evdi/default.nix
+++ b/pkgs/os-specific/linux/evdi/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "evdi";
-  version = "1.10.1";
+  version = "unstable-2022-04-28";
 
   src = fetchFromGitHub {
     owner = "DisplayLink";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-XABpC2g4/e6/2HsHzrBUs6OW1lzgGBYlFAatVcA/vD8=";
+    rev = "39da217e1640f739a5fc4dbf799f79407e71a5f3";
+    sha256 = "sha256-QF6Q2eXzUE+3kEW7c3/mleinMVb6GML/ZgEkwe/qwoo=";
   };
 
   NIX_CFLAGS_COMPILE = "-Wno-error -Wno-error=sign-compare";

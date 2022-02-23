From: "Ivan Popovych" <ivan.popovich000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmk-udev-rules: 0.13.23 -> 0.15.25
Date: Wed, 23 Feb 2022 14:52:37 +0000
Message-ID: <161532.patch.c2a3fe06e322@nixpkgs.nixlore.dev>
In-Reply-To: <161532@nixpkgs.nixlore.dev>
References: <161532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161532/commits/c2a3fe06e3226cf700667b9b34aa555e43fb2bbf
X-GitHub-Login: ipvych
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/qmk-udev-rules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/qmk-udev-rules/default.nix b/pkgs/os-specific/linux/qmk-udev-rules/default.nix
index 7fb5b092ca42..5e956f3baf34 100644
--- a/pkgs/os-specific/linux/qmk-udev-rules/default.nix
+++ b/pkgs/os-specific/linux/qmk-udev-rules/default.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation rec {
   pname = "qmk-udev-rules";
-  version = "0.13.23";
+  version = "0.15.25";
 
   src = fetchFromGitHub {
     owner = "qmk";
     repo = "qmk_firmware";
     rev = version;
-    sha256 = "08d2ri9g6lky3ixd5h0scm95hgc52lcjr3vcnmpdxn780q9ygmkm";
+    sha256 = "4U1/9DgoKZ1Al76lZ2P8x4LIvtqaJPLq81cCSCy+9iE=";
   };
 
   dontBuild = true;

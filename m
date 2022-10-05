From: "Vladyslav M" <dywedir@gra.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.digimend: 10 -> 11
Date: Wed, 05 Oct 2022 19:44:35 +0000
Message-ID: <194637.patch.4bee5de116ee@nixpkgs.nixlore.dev>
In-Reply-To: <194637@nixpkgs.nixlore.dev>
References: <194637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194637/commits/4bee5de116ee7ca3d704c5145dc5b952ec2c0d4f
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/digimend/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/digimend/default.nix b/pkgs/os-specific/linux/digimend/default.nix
index 70fc58232ab4..3763ae3608ca 100644
--- a/pkgs/os-specific/linux/digimend/default.nix
+++ b/pkgs/os-specific/linux/digimend/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "digimend";
-  version = "10";
+  version = "11";
 
   src = fetchFromGitHub {
     owner = "digimend";
     repo = "digimend-kernel-drivers";
     rev = "v${version}";
-    sha256 = "0lifd6cx6aa6hcms4zn4hlla3alra08r0svj5x1l8nlsv0ydnl6i";
+    sha256 = "sha256-64Sqvr/bCeg2yQQvQWR4lMwZf6WZsuICpRAvYrqkPY8=";
   };
 
   postPatch = ''

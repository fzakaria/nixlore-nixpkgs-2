From: "Kimat Boven" <kimat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmrig: 6.6.1 -> 6.12.1
Date: Sat, 22 May 2021 13:30:35 +0000
Message-ID: <124028.patch.a1b2c8a66860@nixpkgs.nixlore.dev>
In-Reply-To: <124028@nixpkgs.nixlore.dev>
References: <124028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124028/commits/a1b2c8a66860066ee3f24fcfa64bd93badf7a3f5
X-GitHub-Login: kimat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/xmrig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/xmrig/default.nix b/pkgs/applications/misc/xmrig/default.nix
index 35a19cb3063e..fc96a01e8ef9 100644
--- a/pkgs/applications/misc/xmrig/default.nix
+++ b/pkgs/applications/misc/xmrig/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   pname = "xmrig";
-  version = "6.6.1";
+  version = "6.12.1";
 
   src = fetchFromGitHub {
     owner = "xmrig";
     repo = "xmrig";
     rev = "v${version}";
-    sha256 = "03phq1c6fylvkg5x7l0bskspr9jdfx61jy67yx2lxhymqgpbf64z";
+    sha256 = "0bi8zzicss93g54kd8ivwfaq75mpwx5vbnl4dh422lrmwpj3v2fl";
   };
 
   nativeBuildInputs = [ cmake ];

From: "Tristan Gosselin-Hane" <starcraft66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ponysay: 3.0.3 -> unstable-2021-03-27
Date: Wed, 27 Oct 2021 16:47:45 +0000
Message-ID: <143190.patch.0c82b458a25c@nixpkgs.nixlore.dev>
In-Reply-To: <143190@nixpkgs.nixlore.dev>
References: <143190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143190/commits/0c82b458a25ce551d06efee24d719df08af1a9f7
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ponysay/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/ponysay/default.nix b/pkgs/tools/misc/ponysay/default.nix
index b27aa32481c0..e75481fcc2c1 100644
--- a/pkgs/tools/misc/ponysay/default.nix
+++ b/pkgs/tools/misc/ponysay/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "ponysay";
-  version = "3.0.3";
+  version = "unstable-2021-03-27";
 
   src = fetchFromGitHub {
     owner = "erkin";
     repo = "ponysay";
-    rev = version;
-    sha256 = "sha256-R2B0TU3ZSEncGsijKgvhaHIbcZa5Dx/jVPxrILBaoVw=";
+    rev = "8a2c71416e70e4e7b0931917ebfd6479f51ddf9a";
+    sha256 = "sha256-LNc83E+7NFYYILORElNlYC7arQKGUJHv6phu+vM5xpQ=";
   };
 
   nativeBuildInputs = [ makeWrapper ];

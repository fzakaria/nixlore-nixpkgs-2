From: "Roxie Gibson" <me@roxxers.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tomb: 2.8.1 -> 2.9
Date: Mon, 25 Jan 2021 13:11:33 +0000
Message-ID: <110769.patch.603f5f5ef3de@nixpkgs.nixlore.dev>
In-Reply-To: <110769@nixpkgs.nixlore.dev>
References: <110769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110769/commits/603f5f5ef3de433f8e0dd4df42b9de6143628397
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7a737bfd298c85d2ae88ed43283d68045debb32f)
---
 pkgs/os-specific/linux/tomb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/tomb/default.nix b/pkgs/os-specific/linux/tomb/default.nix
index c099a6601e4a..2470b5ffcfe5 100644
--- a/pkgs/os-specific/linux/tomb/default.nix
+++ b/pkgs/os-specific/linux/tomb/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   pname = "tomb";
-  version = "2.8.1";
+  version = "2.9";
 
   src = fetchFromGitHub {
     owner  = "dyne";
     repo   = "Tomb";
     rev    = "v${version}";
-    sha256 = "03zj9az5626kjg96rkqr5sjydqwlrzhz0gq35r62sajv6mn2qm6s";
+    sha256 = "0d6vmfcf4kd0p2bcljmdnyc2fmbwvar81cc472zx86r7yc3ih102";
   };
 
   buildInputs = [ sudo zsh pinentry ];

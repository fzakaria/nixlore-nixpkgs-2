From: "K.B.Dharun Krishna" <kbdharunkrishna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] tldr: 1.5.0 -> 1.6.0
Date: Tue, 09 May 2023 17:41:21 +0000
Message-ID: <230914.patch.825989864354@nixpkgs.nixlore.dev>
In-Reply-To: <230914@nixpkgs.nixlore.dev>
References: <230914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230914/commits/825989864354cf08942a48c83e1501b8706d9f0d
X-GitHub-Login: kbdharun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tldr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/tldr/default.nix b/pkgs/tools/misc/tldr/default.nix
index 33e1cda1df58..65864f0400cc 100644
--- a/pkgs/tools/misc/tldr/default.nix
+++ b/pkgs/tools/misc/tldr/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "tldr";
-  version = "1.5.0";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "tldr-pages";
     repo = "tldr-cpp-client";
     rev = "v${version}";
-    sha256 = "sha256-xim5SB9/26FMjLqhiV+lj+Rm5Tk5luSIqwyYb3kXoFY=";
+    sha256 = "sha256-2cd16cd956d15b1d33d7a5e2a2566500ab5766d2fa1b9ee7e49e64acc0352785";
   };
 
   buildInputs = [ curl libzip ];

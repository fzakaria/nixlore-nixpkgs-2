From: "Sebastian Hasler" <sebastian.hasler@stuvus.uni-stuttgart.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] any-nix-shell: 1.2.0 -> 1.2.1
Date: Wed, 24 Feb 2021 21:30:29 +0000
Message-ID: <114278.patch.f42a381c3e39@nixpkgs.nixlore.dev>
In-Reply-To: <114278@nixpkgs.nixlore.dev>
References: <114278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114278/commits/f42a381c3e39e81afd611b94ef4747011ef709fc
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sebastian Hasler <sebastian.hasler@stuvus.uni-stuttgart.de>
---
 pkgs/shells/any-nix-shell/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/any-nix-shell/default.nix b/pkgs/shells/any-nix-shell/default.nix
index 3a9f0a0bfbd1..3bd41a53844c 100644
--- a/pkgs/shells/any-nix-shell/default.nix
+++ b/pkgs/shells/any-nix-shell/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "any-nix-shell";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "haslersn";
     repo = "any-nix-shell";
     rev = "v${version}";
-    sha256 = "05xixgsdfv0qk648r74nvazw16dpw49ryz8dax9kwmhqrgkjaqv6";
+    sha256 = "0q27rhjhh7k0qgcdcfm8ly5za6wm4rckh633d0sjz87faffkp90k";
   };
 
   nativeBuildInputs = [ makeWrapper ];

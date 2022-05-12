From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] srb2: 2.2.8 -> 2.2.10
Date: Thu, 12 May 2022 21:04:48 +0000
Message-ID: <172761.patch.8085bbe67be3@nixpkgs.nixlore.dev>
In-Reply-To: <172761@nixpkgs.nixlore.dev>
References: <172761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172761/commits/8085bbe67be3c031716f263045242921101ebaed
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/srb2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/srb2/default.nix b/pkgs/games/srb2/default.nix
index 76800ba2ece8..ff5e0f430362 100644
--- a/pkgs/games/srb2/default.nix
+++ b/pkgs/games/srb2/default.nix
@@ -31,13 +31,13 @@ assets_optional = fetchurl {
 
 in stdenv.mkDerivation rec {
   pname = "srb2";
-  version = "2.2.8";
+  version = "2.2.10";
 
   src = fetchFromGitHub {
     owner = "STJr";
     repo = "SRB2";
     rev = "SRB2_release_${version}";
-    sha256 = "10prk617pbxkpiyybwwjzv425pkjczfqdb8pxwfyq91aa2rg0kl8";
+    sha256 = "03388n094d2yr5si6ngnggbqhm8b2l0s0qvfnkz49li9bd6a81gg";
   };
 
   nativeBuildInputs = [

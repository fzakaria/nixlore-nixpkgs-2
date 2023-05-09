From: "K.B.Dharun Krishna" <kbdharunkrishna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] tldr/default.nix: update hash
Date: Tue, 09 May 2023 17:41:29 +0000
Message-ID: <230914.patch.e3d238756c67@nixpkgs.nixlore.dev>
In-Reply-To: <230914@nixpkgs.nixlore.dev>
References: <230914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230914/commits/e3d238756c67380bba6d7360b72c846d9d499041
X-GitHub-Login: kbdharun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tldr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/tldr/default.nix b/pkgs/tools/misc/tldr/default.nix
index 2b6af05ce28b..eb5caa836c51 100644
--- a/pkgs/tools/misc/tldr/default.nix
+++ b/pkgs/tools/misc/tldr/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     owner = "tldr-pages";
     repo = "tldr-cpp-client";
     rev = "v${version}";
-    sha256 = "2cd16cd956d15b1d33d7a5e2a2566500ab5766d2fa1b9ee7e49e64acc0352785";
+    sha256 = "sha256-9pBMo+t/44tuT/CisS0w60KaKXjPfNTMr2v6Ftjaf1k=";
   };
 
   buildInputs = [ curl libzip ];

From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid-mencia@inserm.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipboard-jh: 0.8.1 -> 0.8.2
Date: Mon, 02 Oct 2023 15:17:02 +0000
Message-ID: <258597.patch.4b163abc79c9@nixpkgs.nixlore.dev>
In-Reply-To: <258597@nixpkgs.nixlore.dev>
References: <258597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258597/commits/4b163abc79c9bffe5d9c3c60cef3b743dff02a8c
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/clipboard-jh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/clipboard-jh/default.nix b/pkgs/tools/misc/clipboard-jh/default.nix
index fe4f18eea8d2..3443a241c900 100644
--- a/pkgs/tools/misc/clipboard-jh/default.nix
+++ b/pkgs/tools/misc/clipboard-jh/default.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation rec {
   pname = "clipboard-jh";
-  version = "0.8.1";
+  version = "0.8.2";
 
   src = fetchFromGitHub {
     owner = "Slackadays";
     repo = "clipboard";
     rev = version;
-    hash = "sha256-UlN2BjtzS54oImAGM2Kl+j/LwfAyDXtbEMhsijBh/yg=";
+    hash = "sha256-rNaQICUpozooH97CpsLOthFPkiLfxPCN7yWWnfiXNww=";
   };
 
   postPatch = ''

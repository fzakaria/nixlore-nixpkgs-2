From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] falkon: 3.2.0 -> 22.04.0
Date: Fri, 22 Apr 2022 16:47:47 +0000
Message-ID: <169823.patch.eb5d8f193e8c@nixpkgs.nixlore.dev>
In-Reply-To: <169823@nixpkgs.nixlore.dev>
References: <169823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169823/commits/eb5d8f193e8c5e6005645cc6422d6b49a7b465f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/falkon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/falkon/default.nix b/pkgs/applications/networking/browsers/falkon/default.nix
index 6b525fbca9f7..3ecd08341ced 100644
--- a/pkgs/applications/networking/browsers/falkon/default.nix
+++ b/pkgs/applications/networking/browsers/falkon/default.nix
@@ -8,13 +8,13 @@
 
 mkDerivation rec {
   pname = "falkon";
-  version = "3.2.0";
+  version = "22.04.0";
 
   src = fetchFromGitHub {
     owner  = "KDE";
     repo   = "falkon";
     rev    = "v${version}";
-    sha256 = "sha256-esi9YWd1PtQpDBhI1NtWEjZIoMoNUpAF+kQad67mLzE=";
+    sha256 = "sha256-6Z0+j0E4N9g96ODGEoj+ec9X8j/V1QASf79mToW6Vso=";
   };
 
   preConfigure = ''

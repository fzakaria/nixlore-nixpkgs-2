From: "Aniruddh Agarwal" <ani@agrwl.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs-mac: 27.2-8.3 -> 28.1-9.0
Date: Fri, 27 May 2022 21:57:25 +0000
Message-ID: <175017.patch.a401157771c2@nixpkgs.nixlore.dev>
In-Reply-To: <175017@nixpkgs.nixlore.dev>
References: <175017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175017/commits/a401157771c2af25d6342370c1a1d9a5b23fca8a
X-GitHub-Login: butterthebuddha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/emacs/macport.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/macport.nix b/pkgs/applications/editors/emacs/macport.nix
index 867f7214d318..4e70b1ffb5e9 100644
--- a/pkgs/applications/editors/emacs/macport.nix
+++ b/pkgs/applications/editors/emacs/macport.nix
@@ -5,10 +5,10 @@
 
 stdenv.mkDerivation rec {
   pname = "emacs";
-  version = "27.2";
+  version = "28.1";
 
   emacsName = "emacs-${version}";
-  macportVersion = "8.3";
+  macportVersion = "9.0";
   name = "emacs-mac-${version}-${macportVersion}";
 
   src = fetchurl {

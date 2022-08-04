From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] offpunk: 1.4 -> 1.5
Date: Thu, 04 Aug 2022 11:46:35 +0000
Message-ID: <185128.patch.7b5cf21d2e5f@nixpkgs.nixlore.dev>
In-Reply-To: <185128@nixpkgs.nixlore.dev>
References: <185128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185128/commits/7b5cf21d2e5f69eb39c444c7296151125673d1c4
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/offpunk/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/browsers/offpunk/default.nix b/pkgs/applications/networking/browsers/offpunk/default.nix
index c3e73e18de0c..c06e2f5e12ac 100644
--- a/pkgs/applications/networking/browsers/offpunk/default.nix
+++ b/pkgs/applications/networking/browsers/offpunk/default.nix
@@ -5,7 +5,6 @@
   makeWrapper,
   offpunk,
   python3,
-  ripgrep,
   stdenv,
   timg,
   xdg-utils,
@@ -24,7 +23,6 @@ let
   ];
   otherDependencies = [
     less
-    ripgrep
     timg
     xdg-utils
     xsel
@@ -32,14 +30,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "offpunk";
-  version = "1.4";
+  version = "1.5";
 
   src = fetchFromGitea {
     domain = "notabug.org";
     owner = "ploum";
     repo = "offpunk";
     rev = "v${finalAttrs.version}";
-    sha256 = "04dzkzsan1cnrslsvfgn1whpwald8xy34wqzvq81hd2mvw9a2n69";
+    sha256 = "1zg13wajsfrl3hli6sihn47db08w037jjq9vgr6m5sjh8r1jb9iy";
   };
 
   buildInputs = [ makeWrapper ] ++ otherDependencies ++ pythonDependencies;

From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-watcom-v2-unwrapped: unstable-2022-05-04 -> unstable-2022-05-25
Date: Wed, 25 May 2022 10:33:58 +0000
Message-ID: <174466.patch.3048def511d6@nixpkgs.nixlore.dev>
In-Reply-To: <174466@nixpkgs.nixlore.dev>
References: <174466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174466/commits/3048def511d63ec77b479356bee53fa598addcbe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/open-watcom/v2.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/open-watcom/v2.nix b/pkgs/development/compilers/open-watcom/v2.nix
index 751afe8556c5..63a32832b8b0 100644
--- a/pkgs/development/compilers/open-watcom/v2.nix
+++ b/pkgs/development/compilers/open-watcom/v2.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation rec {
   pname = "open-watcom-v2";
-  version = "unstable-2022-05-04";
+  version = "unstable-2022-05-25";
   name = "${pname}-unwrapped-${version}";
 
   src = fetchFromGitHub {
     owner = "open-watcom";
     repo = "open-watcom-v2";
-    rev = "01662ab4eb50c0757969fa53bd4270dbbba45dc5";
-    sha256 = "Nl5mcPDCr08XkVMWqkbbgTP/YjpfwMOo2GVu43FQQ3Y=";
+    rev = "68353803a0e1cb5fbd4cfa8b456839f1f843a510";
+    sha256 = "j1wl02ekd7iMk5dPN3krtdhUWfPhW+K1KyxkkOMJfoU=";
   };
 
   postPatch = ''

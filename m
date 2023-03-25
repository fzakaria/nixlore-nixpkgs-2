From: "Mathieu Rene" <mathieu.rene@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sdrangel: 7.10.0 -> 7.11.0
Date: Sat, 25 Mar 2023 20:00:47 +0000
Message-ID: <223124.patch.b5af7c0f8e1c@nixpkgs.nixlore.dev>
In-Reply-To: <223124@nixpkgs.nixlore.dev>
References: <223124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223124/commits/b5af7c0f8e1ca0fe6bbfc61c14787ca6227fbefc
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/sdrangel/default.nix   | 4 ++--
 pkgs/development/libraries/dab_lib/default.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
index e6e867f477ba..a999612edf37 100644
--- a/pkgs/applications/radio/sdrangel/default.nix
+++ b/pkgs/applications/radio/sdrangel/default.nix
@@ -50,13 +50,13 @@
 
 mkDerivation rec {
   pname = "sdrangel";
-  version = "7.10.0";
+  version = "7.11.0";
 
   src = fetchFromGitHub {
     owner = "f4exb";
     repo = "sdrangel";
     rev = "v${version}";
-    hash = "sha256-hsYt7zGG6CSWeQ9A3GPt65efjZGPu33O5pIhnZjFgmY=";
+    hash = "sha256-zWux84a1MCK0XJXRXcaLHieJ47d4n/wO/xdwTYuuGJw=";
   };
 
   nativeBuildInputs = [ cmake ninja pkg-config ];
diff --git a/pkgs/development/libraries/dab_lib/default.nix b/pkgs/development/libraries/dab_lib/default.nix
index 2838309d5e5c..f90c6633d7c7 100644
--- a/pkgs/development/libraries/dab_lib/default.nix
+++ b/pkgs/development/libraries/dab_lib/default.nix
@@ -4,7 +4,7 @@
 
 stdenv.mkDerivation {
   pname = "dab_lib";
-  version = "unstable-2023-03-25";
+  version = "unstable-2023-03-02";
 
   src = fetchFromGitHub {
     owner = "JvanKatwijk";

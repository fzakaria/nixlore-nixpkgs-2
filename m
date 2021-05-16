From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] organicmaps: 2022.02.19-1-android -> 2022.03.23-4-android
Date: Sun, 16 May 2021 16:42:51 +0000
Message-ID: <123259.patch.a85f8336bbf7@nixpkgs.nixlore.dev>
In-Reply-To: <123259@nixpkgs.nixlore.dev>
References: <123259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123259/commits/a85f8336bbf7299a8c3ca8d5b8b45ee35d5715b8
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/organicmaps/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/organicmaps/default.nix b/pkgs/applications/misc/organicmaps/default.nix
index aa8254517707..7e320e5f367a 100644
--- a/pkgs/applications/misc/organicmaps/default.nix
+++ b/pkgs/applications/misc/organicmaps/default.nix
@@ -20,13 +20,13 @@
 
 mkDerivation rec {
   pname = "organicmaps";
-  version = "2022.02.19-1-android";
+  version = "2022.03.23-4-android";
 
   src = fetchFromGitHub {
     owner = "organicmaps";
     repo = "organicmaps";
     rev = version;
-    sha256 = "sha256-ABjj0AQanev1ekALDwjbFWC5LIc8Km7PGtvn7DpmcWk=";
+    sha256 = "sha256-4VBsHq8z/odD7Nrk9e0sYMEBBLeTAHsWsdgPIN1KVZo=";
     fetchSubmodules = true;
   };
 

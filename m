From: "fortuneteller2k" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] river: 2021-09-30 -> 2021-11-01
Date: Mon, 01 Nov 2021 18:06:52 +0000
Message-ID: <144144.patch.65590d546c32@nixpkgs.nixlore.dev>
In-Reply-To: <144144@nixpkgs.nixlore.dev>
References: <144144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144144/commits/65590d546c32fcef75149eb9d56a225787ba71ce
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/river/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/river/default.nix b/pkgs/applications/window-managers/river/default.nix
index 8cf72adbf85a..ff253b951b84 100644
--- a/pkgs/applications/window-managers/river/default.nix
+++ b/pkgs/applications/window-managers/river/default.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation rec {
   pname = "river";
-  version = "unstable-2021-09-30";
+  version = "unstable-2021-11-01";
 
   src = fetchFromGitHub {
     owner = "ifreund";
     repo = pname;
-    rev = "e6bb373240bc08668c8e6e14996a3f8765941158";
-    sha256 = "sha256-dYruRpsud2XYrVY2f4f2dkRRSh1oU9rn2GRwAkJqW3A=";
+    rev = "363fd3f6a466004eec157a40e51684e56992b857";
+    sha256 = "sha256-RzReUo1p2z4UQaO5n6PKQlEv0vTBGg+1Wq1UIYii0Mo=";
     fetchSubmodules = true;
   };
 

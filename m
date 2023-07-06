From: "Markus Kowalewski markus.kowalewski@fysik.su.se" <mako@builder.fysik.su.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octopus: 12.2 -> 13.0
Date: Thu, 06 Jul 2023 13:31:08 +0000
Message-ID: <241925.patch.3cbc4483f39e@nixpkgs.nixlore.dev>
In-Reply-To: <241925@nixpkgs.nixlore.dev>
References: <241925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241925/commits/3cbc4483f39eaf4101f224b49d56609a66d6e8a2
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/chemistry/octopus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/chemistry/octopus/default.nix b/pkgs/applications/science/chemistry/octopus/default.nix
index 4fb077e4985d..c32f4b8a5f9b 100644
--- a/pkgs/applications/science/chemistry/octopus/default.nix
+++ b/pkgs/applications/science/chemistry/octopus/default.nix
@@ -12,13 +12,13 @@ assert (blas.isILP64 == arpack.isILP64);
 
 stdenv.mkDerivation rec {
   pname = "octopus";
-  version = "12.2";
+  version = "13.0";
 
   src = fetchFromGitLab {
     owner = "octopus-code";
     repo = "octopus";
     rev = version;
-    sha256 = "sha256-tM3D0geOT+8X3EofI+iPR48z8LKFSxQMoO/W/be+OFg=";
+    sha256 = "sha256-CZ+Qmv6aBQ6w11mLvTP6QAJzaGs+vmmXuNGnSyAqVDU=";
   };
 
   nativeBuildInputs = [

From: "Sophie Taylor" <sophie@spacekitteh.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Stellarsolver: 2.2 -> 2.3
Date: Fri, 15 Jul 2022 00:48:26 +0000
Message-ID: <181546.patch.76ec68c7e420@nixpkgs.nixlore.dev>
In-Reply-To: <181546@nixpkgs.nixlore.dev>
References: <181546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181546/commits/76ec68c7e4209f7692d83c15446baa158a952187
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/astronomy/stellarsolver/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/astronomy/stellarsolver/default.nix b/pkgs/development/libraries/science/astronomy/stellarsolver/default.nix
index 754f408ca266..b0519b158b1b 100644
--- a/pkgs/development/libraries/science/astronomy/stellarsolver/default.nix
+++ b/pkgs/development/libraries/science/astronomy/stellarsolver/default.nix
@@ -3,13 +3,13 @@
 
 mkDerivation rec {
   pname = "stellarsolver";
-  version = "2.2";
+  version = "2.3";
 
   src = fetchFromGitHub {
     owner = "rlancaste";
     repo = pname;
     rev = version;
-    sha256 = "sha256-Ay7bszR4D5KKFiVLXfweJcc8jgUSZljnZVblEx7xh8o=";
+    sha256 = "sha256-1g5rs9bzbadbm6ss0c4b0491jqha7yifpfd48y0ilfl5mwwp6x62=";
   };
 
   nativeBuildInputs = [ cmake ];

From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calaos_installer: 3.5 -> 3.11
Date: Sun, 20 Aug 2023 22:49:11 +0000
Message-ID: <250433.patch.f7289e6e8019@nixpkgs.nixlore.dev>
In-Reply-To: <250433@nixpkgs.nixlore.dev>
References: <250433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250433/commits/f7289e6e80195c2876a5e502de95155b7eddc670
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/calaos/installer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/calaos/installer/default.nix b/pkgs/misc/calaos/installer/default.nix
index 575471b2ee51..7b24ddb94d9d 100644
--- a/pkgs/misc/calaos/installer/default.nix
+++ b/pkgs/misc/calaos/installer/default.nix
@@ -2,13 +2,13 @@
 
 mkDerivation rec {
   pname = "calaos_installer";
-  version = "3.5";
+  version = "3.11";
 
   src = fetchFromGitHub {
     owner = "calaos";
     repo = "calaos_installer";
     rev = "v${version}";
-    sha256 = "hx7XVF2iueKFR67U0EvSK1vYZnJBnuOpUOkSjx7h1XY=";
+    sha256 = "sha256-e/f58VtGmKukdv4rIrGljXhA9d/xUycM5V6I1FT5qeY=";
   };
 
   nativeBuildInputs = [ qmake qttools ];

From: "Jarrod Pas" <jarrod@jarrodpas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sage: mark as broken
Date: Mon, 06 Jul 2020 22:48:40 +0000
Message-ID: <92522.patch.fa73920af944@nixpkgs.nixlore.dev>
In-Reply-To: <92522@nixpkgs.nixlore.dev>
References: <92522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92522/commits/fa73920af944023bdc96cd033398b4ebc5d6029f
X-GitHub-Login: jpas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/sage/sage.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/math/sage/sage.nix b/pkgs/applications/science/math/sage/sage.nix
index 4fa8ae6270ba..6decc78930c3 100644
--- a/pkgs/applications/science/math/sage/sage.nix
+++ b/pkgs/applications/science/math/sage/sage.nix
@@ -64,5 +64,7 @@ stdenv.mkDerivation rec {
     description = "Open Source Mathematics Software, free alternative to Magma, Maple, Mathematica, and Matlab";
     license = licenses.gpl2;
     maintainers = with maintainers; [ timokau ];
+    # See https://github.com/NixOS/nixpkgs/issues/92518
+    broken = true;
   };
 }

From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bsp-layout: unstable-2022-06-19 -> unstable-2022-07-27
Date: Thu, 28 Jul 2022 14:25:52 +0000
Message-ID: <183338.patch.7bfdfb3802e4@nixpkgs.nixlore.dev>
In-Reply-To: <183338@nixpkgs.nixlore.dev>
References: <183338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183338/commits/7bfdfb3802e44d21265e02778b42a82be6cf6333
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/bsp-layout/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/bsp-layout/default.nix b/pkgs/tools/misc/bsp-layout/default.nix
index 48f68bebe6c5..e5a78adcadfc 100644
--- a/pkgs/tools/misc/bsp-layout/default.nix
+++ b/pkgs/tools/misc/bsp-layout/default.nix
@@ -14,8 +14,8 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "phenax";
     repo = pname;
-    rev = "181d38443778e81df2d4bc3639063c3ae608f9c7";
-    sha256 = "sha256-4NKI+OnOTYGaJnaPvSoXGJdSSzMo9AjYRLOomp9onoo=";
+    rev = "9d60fc271454ea1bfca598575207a06d8d172d3e";
+    sha256 = "sha256-7bBVWJdgAnXLWzjQGZxVqhku2rsxX2kMxU4xkI9/DHE=";
   };
 
   nativeBuildInputs = [ makeWrapper git bc ];

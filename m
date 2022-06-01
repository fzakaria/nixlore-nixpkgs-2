From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/vapoursynth/default.nix
Date: Wed, 01 Jun 2022 16:04:15 +0000
Message-ID: <175770.patch.36431ec1c5df@nixpkgs.nixlore.dev>
In-Reply-To: <175770@nixpkgs.nixlore.dev>
References: <175770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175770/commits/36431ec1c5df6f201007ea070d38b3759a1a4763
X-GitHub-Login: cid-chan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vapoursynth/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/vapoursynth/default.nix b/pkgs/development/python-modules/vapoursynth/default.nix
index 30c85cdc9c51..bfd5e1ca8b2b 100644
--- a/pkgs/development/python-modules/vapoursynth/default.nix
+++ b/pkgs/development/python-modules/vapoursynth/default.nix
@@ -3,10 +3,12 @@
 buildPythonPackage {
   pname = "vapoursynth";
 
-  inherit (vapoursynth) src version;
+  inherit (vapoursynth) version src;
+
   nativeBuildInputs = [
     cython
   ];
+
   buildInputs = [
     vapoursynth
   ];

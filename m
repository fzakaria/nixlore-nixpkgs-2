From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] Update pkgs/applications/science/machine-learning/uarmsolver/default.nix
Date: Thu, 25 Aug 2022 09:03:34 +0000
Message-ID: <188274.patch.2fbe931bed81@nixpkgs.nixlore.dev>
In-Reply-To: <188274@nixpkgs.nixlore.dev>
References: <188274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188274/commits/2fbe931bed81ede40b321d5c7792fedcf6e32c2d
X-GitHub-Login: firefly-cpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/machine-learning/uarmsolver/default.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/machine-learning/uarmsolver/default.nix b/pkgs/applications/science/machine-learning/uarmsolver/default.nix
index a33ae2394ed3..d6fd50ee10d5 100644
--- a/pkgs/applications/science/machine-learning/uarmsolver/default.nix
+++ b/pkgs/applications/science/machine-learning/uarmsolver/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
 
   installPhase = ''
-   install -D -t $out/bin uARMSolver
+    install -D -t $out/bin uARMSolver
   '';
 
   meta = with lib; {

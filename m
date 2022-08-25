From: "Iztok Fister Jr" <iztok@iztok-jr-fister.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Update pkgs/applications/science/machine-learning/uarmsolver/default.nix
Date: Thu, 25 Aug 2022 09:03:33 +0000
Message-ID: <188274.patch.dd631b7b2fc8@nixpkgs.nixlore.dev>
In-Reply-To: <188274@nixpkgs.nixlore.dev>
References: <188274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188274/commits/dd631b7b2fc823258430f525d3769b6adac6c4c3
X-GitHub-Login: firefly-cpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../science/machine-learning/uarmsolver/default.nix   | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/science/machine-learning/uarmsolver/default.nix b/pkgs/applications/science/machine-learning/uarmsolver/default.nix
index aeccc8a5e6e7..a33ae2394ed3 100644
--- a/pkgs/applications/science/machine-learning/uarmsolver/default.nix
+++ b/pkgs/applications/science/machine-learning/uarmsolver/default.nix
@@ -22,11 +22,10 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-   description = "universal Association Rule Mining Solver";
-   homepage    = "https://github.com/firefly-cpp/uARMSolver";
-   license     = licenses.mit;
-   platforms   = platforms.all;
-   maintainers = with maintainers; [ firefly-cpp ];
+    description = "universal Association Rule Mining Solver";
+    homepage    = "https://github.com/firefly-cpp/uARMSolver";
+    license     = licenses.mit;
+    platforms   = platforms.all;
+    maintainers = with maintainers; [ firefly-cpp ];
   };
-
 }

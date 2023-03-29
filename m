From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calcmysky: unstable-2023-02-11 -> 0.3.0
Date: Wed, 29 Mar 2023 11:30:16 +0000
Message-ID: <223733.patch.2f73fede2ab7@nixpkgs.nixlore.dev>
In-Reply-To: <223733@nixpkgs.nixlore.dev>
References: <223733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223733/commits/2f73fede2ab74d688627a94e51d32ef3391ce422
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/10110111/CalcMySky/compare/c5f281452816d8de775b13a70fb90e79427c93c4...v0.3.0
---
 pkgs/applications/science/astronomy/calcmysky/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/astronomy/calcmysky/default.nix b/pkgs/applications/science/astronomy/calcmysky/default.nix
index bcbc90fa3717..bff3f39e8975 100644
--- a/pkgs/applications/science/astronomy/calcmysky/default.nix
+++ b/pkgs/applications/science/astronomy/calcmysky/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "calcmysky";
-  version = "unstable-2023-02-11";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "10110111";
     repo = "CalcMySky";
-    rev = "c5f281452816d8de775b13a70fb90e79427c93c4";
-    hash = "sha256-mzxtu6YTaZpR17m2WGiSDo/bAPXGJdQskyz7aqtxGoQ=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-QVKyPyod0pxoFge/GAcle9AWXPCLR/seBVWRfs9I9tE=";
   };
 
   nativeBuildInputs = [ cmake wrapQtAppsHook ];

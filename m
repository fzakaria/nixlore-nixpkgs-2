From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] calcmysky: 0.3.0 -> 0.3.1
Date: Fri, 16 Jun 2023 13:13:27 +0000
Message-ID: <238092.patch.c196ad4df9b2@nixpkgs.nixlore.dev>
In-Reply-To: <238092@nixpkgs.nixlore.dev>
References: <238092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238092/commits/c196ad4df9b22cbbc78d3ac251767bb5e87c0eee
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/10110111/CalcMySky/compare/refs/tags/v0.3.0...v0.3.1
---
 pkgs/applications/science/astronomy/calcmysky/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/astronomy/calcmysky/default.nix b/pkgs/applications/science/astronomy/calcmysky/default.nix
index bff3f39e8975..331b1639eb48 100644
--- a/pkgs/applications/science/astronomy/calcmysky/default.nix
+++ b/pkgs/applications/science/astronomy/calcmysky/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "calcmysky";
-  version = "0.3.0";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "10110111";
     repo = "CalcMySky";
     rev = "refs/tags/v${version}";
-    hash = "sha256-QVKyPyod0pxoFge/GAcle9AWXPCLR/seBVWRfs9I9tE=";
+    hash = "sha256-oqYOXoIPVqCD3HL7ShNoF89W725hFHX0Ei/yVJNTS5I=";
   };
 
   nativeBuildInputs = [ cmake wrapQtAppsHook ];

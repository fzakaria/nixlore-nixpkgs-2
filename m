From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/audio/volctl/default.nix
Date: Fri, 02 Oct 2020 18:59:27 +0000
Message-ID: <99410.patch.d3d6a67183dc@nixpkgs.nixlore.dev>
In-Reply-To: <99410@nixpkgs.nixlore.dev>
References: <99410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99410/commits/d3d6a67183dcf8c5e2147c97b399a96f9b555be7
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Elis Hirwing <elis@hirwing.se>
---
 pkgs/tools/audio/volctl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/volctl/default.nix b/pkgs/tools/audio/volctl/default.nix
index cf2e72a95503..67bc657c0a85 100644
--- a/pkgs/tools/audio/volctl/default.nix
+++ b/pkgs/tools/audio/volctl/default.nix
@@ -7,7 +7,7 @@ pythonPackages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "buzz";
     repo = pname;
-    rev = version;
+    rev = "v${version}";
     sha256 = "02scfscf4mdrphzrd7cbwbhpig9bhvaws8qk4zc81z8vvf3mcfv2";
   };
 

From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delve: 1.21.0 -> 1.21.1
Date: Wed, 04 Oct 2023 05:56:04 +0000
Message-ID: <258939.patch.2fe89aa39ba2@nixpkgs.nixlore.dev>
In-Reply-To: <258939@nixpkgs.nixlore.dev>
References: <258939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258939/commits/2fe89aa39ba29d0eb57a535ce92c2c2edea7c7a2
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/go-delve/delve/compare/v1.21.0...v1.21.1
Changelog: https://github.com/go-delve/delve/releases/tag/v1.21.1
Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/development/tools/delve/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/delve/default.nix b/pkgs/development/tools/delve/default.nix
index 13921b61ff94..17850877beed 100644
--- a/pkgs/development/tools/delve/default.nix
+++ b/pkgs/development/tools/delve/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "delve";
-  version = "1.21.0";
+  version = "1.21.1";
 
   src = fetchFromGitHub {
     owner = "go-delve";
     repo = "delve";
     rev = "v${version}";
-    sha256 = "sha256-bDxpXm53PCdUQDq6pIigutY1JxrGWfsPkVSA+0i3vr0=";
+    sha256 = "sha256-fktLRqXWoTtblPYnK9u5WwVP1HSlzOFwfKSlq7PNDGk=";
   };
 
   vendorHash = null;

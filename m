From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] searxng: unstable-2023-03-13 -> unstable-2023-05-19
Date: Sun, 21 May 2023 12:52:01 +0000
Message-ID: <233226.patch.456ca207811d@nixpkgs.nixlore.dev>
In-Reply-To: <233226@nixpkgs.nixlore.dev>
References: <233226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233226/commits/456ca207811d1ce01534f158e37f8c327d7c8e53
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/searxng/searxng/compare/295c87a926c3deb1e438234550a9d8fbbaad17fa..d867bf17e6d2f9a7c83c9a1ffafda5184a24c0e3
---
 pkgs/servers/web-apps/searxng/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/web-apps/searxng/default.nix b/pkgs/servers/web-apps/searxng/default.nix
index 9ea17db9ee13..86ea435d94ae 100644
--- a/pkgs/servers/web-apps/searxng/default.nix
+++ b/pkgs/servers/web-apps/searxng/default.nix
@@ -5,13 +5,13 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "searxng";
-  version = "unstable-2023-03-13";
+  version = "unstable-2023-05-19";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
-    rev = "295c87a926c3deb1e438234550a9d8fbbaad17fa";
-    sha256 = "sha256-ItPFUyyuctx/yyMVUn5Ez9f+taNiV6FR0q9wz1jwk8M=";
+    rev = "d867bf17e6d2f9a7c83c9a1ffafda5184a24c0e3";
+    sha256 = "sha256-W7/8/3FzwErPkRlfuyqajova6LRKarANPtc6L/z20CI=";
   };
 
   postPatch = ''

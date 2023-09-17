From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.gradio-client: 0.5.0 -> 0.5.1
Date: Sun, 17 Sep 2023 20:44:54 +0000
Message-ID: <255751.patch.97889ed42355@nixpkgs.nixlore.dev>
In-Reply-To: <255751@nixpkgs.nixlore.dev>
References: <255751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255751/commits/97889ed423553a287addc82f3c24fc1ec0803c78
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gradio-app/gradio/compare/ba4c6d9e65138c97062d1757d2a588c4fc449daa...51a0a2e5578329d77c507725feb2c9c30b59deb7
---
 pkgs/development/python-modules/gradio/client.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gradio/client.nix b/pkgs/development/python-modules/gradio/client.nix
index ce866a67b4cc..cb75ac0d2d33 100644
--- a/pkgs/development/python-modules/gradio/client.nix
+++ b/pkgs/development/python-modules/gradio/client.nix
@@ -41,7 +41,7 @@ in
 
 buildPythonPackage rec {
   pname = "gradio_client";
-  version = "0.5.0";
+  version = "0.5.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -51,9 +51,9 @@ buildPythonPackage rec {
     owner = "gradio-app";
     repo = "gradio";
     #rev = "refs/tags/v${gradio.version}";
-    rev = "ba4c6d9e65138c97062d1757d2a588c4fc449daa"; # v3.43.1 is not tagged...
+    rev = "51a0a2e5578329d77c507725feb2c9c30b59deb7"; # v3.44.4 is not tagged...
     sparseCheckout = [ "client/python" ];
-    hash = "sha256-savka4opyZKSWPeBqc2LZqvwVXLYIZz5dS1OWJSwvHo=";
+    hash = "sha256-lCr2kL20IeyoHMYg5iJh2HnrSDOFJmJRAVvXUA++aQw=";
   };
   prePatch = ''
     cd client/python

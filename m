From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.aiolifx-effects: 0.2.2 -> 0.3.0
Date: Thu, 27 Oct 2022 19:36:16 +0000
Message-ID: <198124.patch.60058e0a17e5@nixpkgs.nixlore.dev>
In-Reply-To: <198124@nixpkgs.nixlore.dev>
References: <198124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198124/commits/60058e0a17e557098217fd6897451e08fd96cc78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiolifx-effects/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiolifx-effects/default.nix b/pkgs/development/python-modules/aiolifx-effects/default.nix
index 201fdb32a0be..5702aa0254ac 100644
--- a/pkgs/development/python-modules/aiolifx-effects/default.nix
+++ b/pkgs/development/python-modules/aiolifx-effects/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "aiolifx-effects";
-  version = "0.2.2";
+  version = "0.3.0";
   disabled = !isPy3k;
 
   src = fetchPypi {
     inherit version;
     pname = "aiolifx_effects";
-    sha256 = "sha256-qkXJDYdJ+QyQWn/u7g6t4QJG1uSqle+a5RhTkPPsHKo=";
+    sha256 = "sha256-6mFsQMrsEMhO9drsMMRhv8QY+eDPuskpJyazx3vG7Ko=";
   };
 
   propagatedBuildInputs = [ aiolifx ];

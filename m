From: "Phil Clifford" <philip.clifford@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] quickemu: 4.6 -> 4.7 https://github.com/quickemu-project/quickemu/releases/tag/4.7
Date: Thu, 04 May 2023 10:23:06 +0000
Message-ID: <229868.patch.bbda5a4ad9ea@nixpkgs.nixlore.dev>
In-Reply-To: <229868@nixpkgs.nixlore.dev>
References: <229868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229868/commits/bbda5a4ad9ead54920d246bfe8a4c8219ef1fbef
X-GitHub-Login: philclifford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/quickemu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
index ccfc23913fe7..2cb036e7e22d 100644
--- a/pkgs/development/quickemu/default.nix
+++ b/pkgs/development/quickemu/default.nix
@@ -49,13 +49,13 @@ in
 
 stdenv.mkDerivation rec {
   pname = "quickemu";
-  version = "4.6";
+  version = "4.7";
 
   src = fetchFromGitHub {
     owner = "quickemu-project";
     repo = "quickemu";
     rev = version;
-    hash = "sha256-C/3zyHnxAxCu8rrR4Znka47pVPp0vvaVGyd4TVQG3qg=";
+    hash = "sha256-6ctO11dKUj+CnHPVdj705uTwx31zKNQp6AUb/0kCgK8=";
   };
 
   postPatch = ''

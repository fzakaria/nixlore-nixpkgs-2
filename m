From: "Eduardo Quiros" <eduardo@eduardoquiros.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quickemu: 4.6 -> 4.7
Date: Fri, 28 Apr 2023 22:22:00 +0000
Message-ID: <228808.patch.503039f741d0@nixpkgs.nixlore.dev>
In-Reply-To: <228808@nixpkgs.nixlore.dev>
References: <228808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228808/commits/503039f741d0b24059284a3ca4568598da9b781b
X-GitHub-Login: equirosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/quickemu-project/quickemu/compare/4.6...4.7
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

From: "MJ Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] entangled: 2.4.3 -> 2.8.1
Date: Sat, 12 Dec 2026 23:10:08 +0000
Message-ID: <601583.patch.a6b75265195b@nixpkgs.nixlore.dev>
In-Reply-To: <601583@nixpkgs.nixlore.dev>
References: <601583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601583/commits/a6b75265195b44c4e21ffcdc3f402bb3e3f42b11
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/entangled/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/entangled/package.nix b/pkgs/by-name/en/entangled/package.nix
index a8d59f8c1e61..4eecf2f275d1 100644
--- a/pkgs/by-name/en/entangled/package.nix
+++ b/pkgs/by-name/en/entangled/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "entangled";
-  version = "2.4.3";
+  version = "2.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "entangled";
     repo = "entangled.py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ORUjjoxHRseupuB7K/BO8xBEgn3hTbkGuUp2VTP6PLs=";
+    hash = "sha256-5gxfRMZ7f3SkPLFPIF9uJUrJG2hKP+NK6Ka39hKFS7Q=";
   };
 
   build-system = [ python3Packages.hatchling ];

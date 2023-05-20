From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeze: 1.1 -> 1.3
Date: Sat, 20 May 2023 11:50:13 +0000
Message-ID: <233006.patch.65bcc91beac0@nixpkgs.nixlore.dev>
In-Reply-To: <233006@nixpkgs.nixlore.dev>
References: <233006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233006/commits/65bcc91beac09f8d675862e85f4ea436ed469b5b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/optiv/Freeze/compare/v1.1...v1.3
---
 pkgs/tools/security/freeze/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/freeze/default.nix b/pkgs/tools/security/freeze/default.nix
index dd6580382339..a8a8dbb59346 100644
--- a/pkgs/tools/security/freeze/default.nix
+++ b/pkgs/tools/security/freeze/default.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "freeze";
-  version = "1.1";
+  version = "1.3";
 
   src = fetchFromGitHub {
     owner = "optiv";
     repo = "Freeze";
     rev = "v${version}";
-    hash = "sha256-ySwd7xs9JdJuBvqKC4jI/qA6qVHbYPPUEG7k6joSkRk=";
+    hash = "sha256-BE5MvCU+NfEccauOdWNty/FwMiWwLttPh7eE9+UzEMY=";
   };
 
   vendorHash = "sha256-R8kdFweMhAUjJ8zJ7HdF5+/vllbNmARdhU4hOw4etZo=";

From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acme-sh: 3.0.5 -> 3.0.6
Date: Fri, 09 Jun 2023 14:20:58 +0000
Message-ID: <236854.patch.fa8890267169@nixpkgs.nixlore.dev>
In-Reply-To: <236854@nixpkgs.nixlore.dev>
References: <236854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236854/commits/fa88902671691d9118e11dbd4658cf7c3df6c9f5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RCE fix

https://github.com/acmesh-official/acme.sh/releases/tag/3.0.6
diff: https://github.com/acmesh-official/acme.sh/compare/3.0.5...3.0.6
(cherry picked from commit 5441932945f73b7869fa376a3c03627e02aa666e)
---
 pkgs/tools/admin/acme-sh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/acme-sh/default.nix b/pkgs/tools/admin/acme-sh/default.nix
index d6c661583e6e..63515281351b 100644
--- a/pkgs/tools/admin/acme-sh/default.nix
+++ b/pkgs/tools/admin/acme-sh/default.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "acme.sh";
-  version = "3.0.5";
+  version = "3.0.6";
 
   src = fetchFromGitHub {
     owner = "acmesh-official";
     repo = "acme.sh";
     rev = "refs/tags/${version}";
-    hash = "sha256-IDhJRIsk+a+tP+ZeNm6nGvkDh54M0uvAMnSWHbCF3E8=";
+    hash = "sha256-4Chqdr4a9+T+/o1vCPY5xMREoYl0HxY3OlGRD86ulGs=";
   };
 
   nativeBuildInputs = [

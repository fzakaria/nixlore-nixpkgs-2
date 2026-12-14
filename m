From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ast-grep: 0.51.3 -> 0.51.4
Date: Mon, 14 Dec 2026 02:58:40 +0000
Message-ID: <602163.patch.c0a9060e283f@nixpkgs.nixlore.dev>
In-Reply-To: <602163@nixpkgs.nixlore.dev>
References: <602163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602163/commits/c0a9060e283f2d8f30523ee72a93a40c0cfb7f6f
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ast-grep/ast-grep/compare/0.51.3...0.51.4
Changelog: https://github.com/ast-grep/ast-grep/blob/0.51.4/CHANGELOG.md

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/as/ast-grep/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/as/ast-grep/package.nix b/pkgs/by-name/as/ast-grep/package.nix
index d5cde68d1b15..1177def7371b 100644
--- a/pkgs/by-name/as/ast-grep/package.nix
+++ b/pkgs/by-name/as/ast-grep/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ast-grep";
-  version = "0.51.3";
+  version = "0.51.4";
 
   __structuredAttrs = true;
 
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ast-grep";
     repo = "ast-grep";
     tag = finalAttrs.version;
-    hash = "sha256-GAWLOX5e12YOpYGBK9Oq7xtsKU3EpejyBzoEGP+zivI=";
+    hash = "sha256-e633y2CVjNMq7yBt9XsLiLMc+CS3Q0pKUDqE/5sW/SM=";
   };
 
   # error: linker `aarch64-linux-gnu-gcc` not found
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rm .cargo/config.toml
   '';
 
-  cargoHash = "sha256-HklIyYa3lGwlrDgiUMUZCE95mf8h83TJofDP9QcSRL0=";
+  cargoHash = "sha256-O97jE3GbRtG6tLRp1TAn+mc3KFfGsYu1C5l93iUPrOI=";
 
   nativeBuildInputs = [ installShellFiles ];
 

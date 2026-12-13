From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llmfit: 1.1.21 -> 1.1.23
Date: Sun, 13 Dec 2026 00:32:32 +0000
Message-ID: <601614.patch.cde501677142@nixpkgs.nixlore.dev>
In-Reply-To: <601614@nixpkgs.nixlore.dev>
References: <601614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601614/commits/cde501677142a1f5f12355684025584e3651f178
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llmfit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/llmfit/package.nix b/pkgs/by-name/ll/llmfit/package.nix
index c9e105fc0365..4c3a5c57a61b 100644
--- a/pkgs/by-name/ll/llmfit/package.nix
+++ b/pkgs/by-name/ll/llmfit/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "llmfit";
-  version = "1.1.21";
+  version = "1.1.23";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "AlexsJones";
     repo = "llmfit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-q48hPucmCNSAn+3GpfRTWcVNzpWmS8FTBqUp1MXi2r8=";
+    hash = "sha256-5+QpIHVFIPMwdCxjNRA5obRyruQAczAGNN3gZCc9dvk=";
   };
 
-  cargoHash = "sha256-7tbX40FCv3aUvi3qHrU7nfOC7bRgK9DS1onaMu6eyGQ=";
+  cargoHash = "sha256-d5DZyZLl24vBJwiu5rvEG7S39KKkUoo2Vuub1j7tPTo=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;

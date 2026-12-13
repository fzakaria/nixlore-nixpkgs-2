From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cell: 0.5.2 -> 0.5.3
Date: Sun, 13 Dec 2026 12:18:29 +0000
Message-ID: <601824.patch.454b4e7f2302@nixpkgs.nixlore.dev>
In-Reply-To: <601824@nixpkgs.nixlore.dev>
References: <601824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601824/commits/454b4e7f23021e7e3f084a68dd98f9571ca186bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cell/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ce/cell/package.nix b/pkgs/by-name/ce/cell/package.nix
index 2b69dba67bb6..f49eb6c3c1a9 100644
--- a/pkgs/by-name/ce/cell/package.nix
+++ b/pkgs/by-name/ce/cell/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cell";
-  version = "0.5.2";
+  version = "0.5.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "garritfra";
     repo = "cell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MQOKuOQpo3uH3ERWsaOSzIszDKe2UFHOysXRGMK+X88=";
+    hash = "sha256-/YQLZUBdIejMoCvXCbJDby5DSyU+sxjqVJ8hCH6RUPA=";
   };
 
-  cargoHash = "sha256-F1XuremAuk6qYdLX9zUfqMj6g0WO4fUWLcQkaZPoZW0=";
+  cargoHash = "sha256-pUVrZw1SVQU93a577pUb1hIufgVluSPp12U2AvoR1nc=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];

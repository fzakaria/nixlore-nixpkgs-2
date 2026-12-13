From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerospace: 0.21.3-Beta -> 0.22.1-Beta
Date: Sun, 13 Dec 2026 11:28:20 +0000
Message-ID: <601806.patch.8a2392ee0b2e@nixpkgs.nixlore.dev>
In-Reply-To: <601806@nixpkgs.nixlore.dev>
References: <601806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601806/commits/8a2392ee0b2e58cb69f3d9e967df2761d1494c75
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nikitabobko/AeroSpace/releases/tag/v0.22.0-Beta
Changelog: https://github.com/nikitabobko/AeroSpace/releases/tag/v0.22.1-Beta
Assisted-by: Pi (OpenAI GPT-6.3 Astra)
---
 pkgs/by-name/ae/aerospace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
index 9bdabc913321..347459eda11f 100644
--- a/pkgs/by-name/ae/aerospace/package.nix
+++ b/pkgs/by-name/ae/aerospace/package.nix
@@ -11,14 +11,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "aerospace";
-  version = "0.21.3-Beta";
+  version = "0.22.1-Beta";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchzip {
     url = "https://github.com/nikitabobko/AeroSpace/releases/download/v${finalAttrs.version}/AeroSpace-v${finalAttrs.version}.zip";
-    hash = "sha256-JHXtF3IKUbge7z2cMBi4L9IruiByNPCIKugLe4ymvys=";
+    hash = "sha256-t41X97NUwa6KChmLSbnJz1TGHBY04s1eXlzJtFuod+U=";
   };
 
   # Stripping replaces the signature on the vendor-signed app.

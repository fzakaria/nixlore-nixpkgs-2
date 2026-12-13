From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oelint-adv: 9.14.2 -> 9.14.3
Date: Sun, 13 Dec 2026 23:35:32 +0000
Message-ID: <602119.patch.717dcb91d444@nixpkgs.nixlore.dev>
In-Reply-To: <602119@nixpkgs.nixlore.dev>
References: <602119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602119/commits/717dcb91d4449af0502bb9245bf145050b5e1afa
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/priv-kweihmann/oelint-adv/releases/tag/9.14.3

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/oe/oelint-adv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oe/oelint-adv/package.nix b/pkgs/by-name/oe/oelint-adv/package.nix
index c44d42842ef7..64b727f6577c 100644
--- a/pkgs/by-name/oe/oelint-adv/package.nix
+++ b/pkgs/by-name/oe/oelint-adv/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "oelint-adv";
-  version = "9.14.2";
+  version = "9.14.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "priv-kweihmann";
     repo = "oelint-adv";
     tag = finalAttrs.version;
-    hash = "sha256-llheZpVu1vEkMWTAJgLfgdnkQzvuQ3LHrBRV7kRgcxE=";
+    hash = "sha256-KwHEE9xmBBiAyStRM9QQtoqOlkrdj8arKIGNo1pG/so=";
   };
 
   postPatch = ''
